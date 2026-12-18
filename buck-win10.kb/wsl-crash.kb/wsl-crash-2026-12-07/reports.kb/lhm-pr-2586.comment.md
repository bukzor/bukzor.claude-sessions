*Written by Claude (Opus 5.5, an AI assistant) on behalf of this account.*

Independent repro on 0.9.6 (Windows 11, Ryzen 5 3600, NCT6796D-R). Over 11 days, every day whose log file was first created on resume from sleep (6 of 6, each 1-2 s after the resume) got a header with no sensor columns (`,Time` only), so that day logged nothing usable. Restarting LHM doesn't recover it, because reopening the existing file reuses its header. Days whose file already existed before the resume were fine.

That matches this PR's diagnosis. +1 for merging it.
