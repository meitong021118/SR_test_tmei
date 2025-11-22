import warnings
from contextlib import contextmanager
import os
import subprocess


@contextmanager
def suppress_stdout():
    """Suppress all output including C++ program output"""
    # Save original file descriptors
    original_stdout_fd = os.dup(1)
    original_stderr_fd = os.dup(2)

    # Create a null file descriptor
    with open(os.devnull, 'w') as null_file:
        null_fd = null_file.fileno()

        # Redirect stdout and stderr to null
        os.dup2(null_fd, 1)
        os.dup2(null_fd, 2)

        # Save original warning settings
        original_warnings = warnings.filters[:]
        warnings.simplefilter("ignore")

        # Save original subprocess.Popen
        original_popen = subprocess.Popen

        # Monkey patch subprocess.Popen to suppress output
        def silent_popen(*args, **kwargs):
            kwargs['stdout'] = subprocess.DEVNULL
            kwargs['stderr'] = subprocess.DEVNULL
            return original_popen(*args, **kwargs)

        subprocess.Popen = silent_popen

        try:
            yield
        finally:
            # Restore original file descriptors
            os.dup2(original_stdout_fd, 1)
            os.dup2(original_stderr_fd, 2)

            # Close the saved file descriptors
            os.close(original_stdout_fd)
            os.close(original_stderr_fd)

            # Restore warning settings
            warnings.filters = original_warnings

            # Restore original subprocess.Popen
            subprocess.Popen = original_popen
