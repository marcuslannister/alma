"""The compile cache records this tree's paths as /^src and /^wt (Config/Debug.xcconfig).
Point LLDB back at the tree this file is in, so breakpoints and sources resolve."""
import os


def __lldb_init_module(debugger, _):
    ios = os.path.dirname(os.path.dirname(os.path.realpath(__file__)))
    debugger.HandleCommand(
        f'settings append target.source-map "/^src" "{ios}" "/^wt" "{os.path.dirname(ios)}"'
    )
