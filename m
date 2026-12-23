Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046900;
	b=MDOaXBQZncrb6l8+fZhDkQiNfqKdXIwpU6Kw3lbRx4/kMP9Fg1jPAl8gY3iXW0JOmEQD
	 c2aH2mbC7iOmQO15koVEgBsG6e9vTP+rmVIR2/1gl1MadEK9E+RUMmia09xax2pR5lsQ4
	 fvzP9wS0niks6++9MU7bM2gJTljtHRXWe+mwigPPb64J0u6p5tnIjptTCslJ5AhbTuduv
	 Aa2liOJRK9EUrg1/h1fMvPqOTB2NStkZHHjPRfkY7NS/myoExUD7Jg+76wv4etIAnHV6T
	 2tPB0sLFKQoAJh/SZ5Fb4FnHzHxNatDbP400vvm3pbyxbY35b7wBh+4hUdJ5oomGgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=nBpI/umkhvhPgaNTKwboqRVw6rq2p17cHJDUG3HsgsQ=;
	b=YPp7jrK9sM+Sk7CkIt+wCEX5o02FILNSaVigX64L3sOn0kI64qlwLul3c2cTH3k41z32
	 K+5tGH4dOHd/IQwfr0PyPT7MuCZbYR/Qx9qrTlIXHVLGn5iIGx0DwtmleOvi9lLNP5fIo
	 1vbSFn15cWFapEkHMTBqUXCA6pY5VEWuTJItCUm4pPyICNUbzuc79GIFRAD6WP/2KwZEy
	 4eD0hVEBEAvLqG+WBOc8hzALvDXP3QvaPpBLrd00NJ10uRd0USa+QCjjzEB4iOIlTBI/C
	 RsocFSsqOTlwGoeMCpe8b0aVrsk6KWjd7UcycvcnrixSNqTswIIsyWb41A+3JBwmw4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B01QdFKv;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70102606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70102606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B01QdFKv
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-926505c05cbso9776666d6.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046899; x=1798651699; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nBpI/umkhvhPgaNTKwboqRVw6rq2p17cHJDUG3HsgsQ=;
        b=B01QdFKvVmvJAQHsxYQkddoTu/Kh9Ixf2C1+044ttUTeKhYCRrU9sz4dvLC9O2m3OX
         yP1RvY4QFtZJ9wdDEw0xePsC2FuGNYiluXqEyM9rRTt05yP2m9wynuoq8iBHTyMBMPwH
         /eIG1bVib49wd2APbaWp0wXjQgG1ItFMiE8KIWo78V/Hwra/AVEXb+xgMBEcFpR5fLiX
         lBy+CGx7vf/DvzJQ41RfBrmbddoeQqeAHd6scd58NFT3SqAsYEr3cmiC8Lr04vT6I64b
         q+L+6c2ApNbgmaxQSpR4I3x5A3r7yWdK5FG75a5TBk+/Fdu3TlYBBoRCoP7hpdBkU4mz
         wo9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046899; x=1798651699;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nBpI/umkhvhPgaNTKwboqRVw6rq2p17cHJDUG3HsgsQ=;
        b=sCIPa/bmVRE957ILFFDjyQzlLbKJVRfJEH7tqv8zVVoCvsMd8LERJ/sQOl9QXKkZjr
         VZdwtF3M9D6YmSP5BrfFrTk3nWjxkd/XpflRKwRbtyorsFb1hVq3pyGM+HDys7GKOgyE
         2b/LXE+jBTmGHAUJurgDnarKxkSuRKTNmJ8Nev7sKwoodFggOLtvK7Fx2lqiP/ucra3a
         3WYWiay+asi0tjLqiiG/GNdyBJE/yAh6cZWwfyuQcJ+Z0uVbdN3rHi6oR2oOw663mvj1
         8NV+YlG8nf/RpWUoeBxvkTu97EZjs9WX241OXUar4x0G44nF54jlx4itRbTcFlwoiIDj
         by0g==
X-Gm-Message-State: AB4q+uFLDpZeIGElY8d2kDwkkL2SYYajrHYhGmrhYp17p2q6HKA8AB9d
	oOKFWT+IHAR4Reu/78ZAK2kOAYujBiszZSCRG3iYYVBvxOh6NzSYMhz13kZXMg==
X-Gm-Gg: AZFdTZe/QIBHqPWRa0gI2jtgfzvoSofV+Rz8QvflNOjbhZcMJf8onWraNdSnKIzqx+Q
	dbiXFj7AlscyV2CbebrPtfP+O1QPl/crEiMp3tZdwxlBQD4XQysJH5kqPY2aDXYr1c/H2HgbNKc
	3bG6wyI3MFQWnwT6vi3MyZiKKiZ3QXsInx1tQyX1NnofpE9Nxl667/lqT9k2UAVHNwzHgISnD2+
	zXnpcWSwd/0EyAIlr9QNji0GZGqZyHS9OCykE31NR3RYTMVIfFpJmAA19Dm4b1zc0L4P+H2MgXf
	MbKjVdahMWKC+l1uvRtolDL5Ht4DabM7siw1VcKc/fJRY3SH62igUzEaYMW223dkzswQ9kLJTZ8
	kRYhawFNfvWgZlhAk6Lwl9lIB2bAOkdv0raAZx0P8yGUhqThIFBbqQG67/DZxk6LvlKr5Vvg/vZ
	lchIYgtMgr4IZyfDFJSdoQMspuV+zWtaOOrcYG4Km4jOTxJh4n1HWC25pr+OuprBtov6PfQYLtv
	Nm7c5S/CoB0I8Z66oCz7xj8oJOw5rm++qXdhNlxBXLp/ivHv5XG9w0kLfiACDllYbycQESuWak/
	ez4LgoRYCg==
X-Received: by 2002:a05:6214:1c85:b0:924:7940:6ed0 with SMTP id 6a1803df08f44-9249fd35aecmr124037076d6.19.1798046899158;
        Wed, 23 Dec 2026 09:28:19 -0800 (PST)
Received: from [172.17.0.2] ([172.206.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm113012756d6.0.2026.12.23.09.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:28:18 -0800 (PST)
Message-ID: <6b2c04b2.2a8138a3.328424.4a34@mx.google.com>
Date: Wed, 23 Dec 2026 09:28:18 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0197823284081870647=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: Bluetooth: PA: Periodic advertising sockets
In-Reply-To: <20261223124020.355308-2-rolandschober1968@gmail.com>
References: <20261223124020.355308-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0197823284081870647==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252295/

---Test result---

Test Summary:
CheckPatch                    FAIL      8.16 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      1.95 seconds
SubjectPrefix                 PASS      0.76 seconds
BuildKernel                   PASS      24.21 seconds
CheckAllWarning               PASS      27.29 seconds
CheckSparse                   WARNING   30.94 seconds
BuildKernel32                 PASS      24.90 seconds
CheckKernelLLVM               PASS      24.80 seconds
TestRunnerSetup               PASS      568.07 seconds
TestRunner_l2cap-tester       PASS      16.01 seconds
TestRunner_iso-tester         PASS      11.65 seconds
TestRunner_bnep-tester        PASS      2.91 seconds
TestRunner_mgmt-tester        FAIL      85.05 seconds
TestRunner_rfcomm-tester      PASS      4.18 seconds
TestRunner_sco-tester         PASS      5.18 seconds
TestRunner_ioctl-tester       PASS      4.34 seconds
TestRunner_mesh-tester        PASS      4.20 seconds
TestRunner_smp-tester         PASS      4.06 seconds
TestRunner_userchan-tester    PASS      2.95 seconds
TestRunner_6lowpan-tester     PASS      4.10 seconds
IncrementalBuild              PASS      88.75 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v2,1/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#147: 
[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

WARNING: Non-standard signature: Assisted-by:
#150: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#150: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 2 warnings, 0 checks, 56 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15122435.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,2/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15122436.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,3/6] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#173: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#173: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#263: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 961 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15122437.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,4/6] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#158: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#158: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 157 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15122438.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,5/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#137: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#137: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 143 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15122439.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,6/6] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#159: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#159: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 444 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15122440.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: TestRunner_mgmt-tester - FAIL
Desc: Run mgmt-tester with test-runner
Output:
Total: 531, Passed: 529 (99.6%), Failed: 2, Not Run: 0

Failed Test Cases
Read Exp Feature - Success                           Failed       0.015 seconds
Read Exp Feature - Success (Index None)              Failed       0.015 seconds


https://github.com/bluez/bluetooth-next/pull/1434

---
Regards,
Linux Bluetooth


--===============0197823284081870647==--
