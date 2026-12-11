Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987569;
	b=Yz24uUm59nKliqywJbRxPqBo2Ml0e+c3XZr4TTMl6xzIyixnnRyr3szozdqfjkrg6jQ5
	 2mmk1SkdjhJmuckn27h7W0v3E0X/XeS551MtHXo8T/pSqHTC78uZ2VBrcXcS/W0iTk1Ux
	 dom3/xG30EsGNq+igTbfp49vlMLAv5D40oS9yVgJdTcLsJF9SE+GIr4pXpur3lK3iyUN7
	 AwGxzdA7KMwmZCcH1c67JAGXNw9h0twNEd/8Sw+rWSLkIL6O8BPi4jzq9QGV8YTwkmIfj
	 hkAa+CbP+hzqxnAGjpjiB7hS305/nhl9wybTi1mProWxUDVNnBk/uuJP1ubEU+9VgZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=xnLlO9AzSuiYllPIiKeUEHb6dwZuF6K+hOJEz8Y/wBE=;
	b=B5CAHT71JlVFCq4GQqOJ3YIytFQ3SfQ59OBJJ3IoK2KFvpbsEe8Q6IfmDj0ZKKU6XKRf
	 +ftUohMUw8Ue9PHR6Pk/uh9Hh4IJwSVOXI4SA4dGrhDqRarq8ZEn/15xSvf6EGmYrDy1o
	 qGSla38MvOlzCE84rg7Exy911Us4zT8TDwRV5JyYn7AbvxtSIaF+q4OhWA9XXUBRQJbkW
	 PbidYmaahNLXNf4UfzmUl9VdM/CgvjcI0rzrKMq6Fgu2DSx+JN6wZXuLqo1S8SmN5zomz
	 g93wjm3FW9uvzm1jxcULz1TlbINRqFSmjg8V7gtfsiCY9GHw68nw4hFs3PwsRhrrapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9B7NIUZ;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D364606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D364606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9B7NIUZ
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921df7e7f36so10124466d6.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 03:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987568; x=1797592368; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xnLlO9AzSuiYllPIiKeUEHb6dwZuF6K+hOJEz8Y/wBE=;
        b=c9B7NIUZpOwSGQCScrthl3CPnE9xH0wTtEZjyM55Ku6LVPTqND25mT4w3o8gNvfv/4
         QWjLiJqoNYNdjNTJXkXlQZHBxVEY5k8pk3riarbV6q7iXhd9GrQlP+xG/3QGx34w/EnW
         J0oS6Qq6UwS1KVF0ljluIeprR04wWdRLVNnPwUkNcPm/gnE0o4puzmPVYD50MoiWWMxT
         TyPgjbQu3RUkWi312bb6vhbz8OxLPyPLqjNf4TmlTc2/55RHyZtkDJZU1k2JhnQ3jD07
         fNBcubdT6qZGv1029llG6do6ieGQNZH0ZORSX3Mrxuo6lsa8q987ceIQ5IZRm5JsBVkI
         epdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987568; x=1797592368;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xnLlO9AzSuiYllPIiKeUEHb6dwZuF6K+hOJEz8Y/wBE=;
        b=rYjLloRGaiT7VMEOSVm/JoyKw3HWxHwnyCcSksFjFsdKfs64ifPlIZfYGt3UsLRyVU
         0d79F9V3rOHfWALOrZcjWmn8B03dlxdHCuFZeikS46ad19tz2FL14toe/ful/iAUUSjS
         BQzIh3QmrfIbWMevqjHQCA5i9fPtxRW6qTbdKciW3VrPNCNO67DINcvQRmRKX1wxzii8
         5J7WvQqJ6IRkZotnjeigQfGLxL+WzIJ+2Pk8U4bKZ5zfVFG/mTRdTwKGQe/emvtCJ3km
         VFyNlvEW1wgLnRLDihNlLfBiDKGGpeYUnhupGMOw4E4Zl9y6vJzfSlZS1SOyLtYMJB+X
         RLOA==
X-Gm-Message-State: APuU4Z9DXMz7t8q8UUhcDR/iCbDBoCYbAA9N+2brWeUoAr8a2FfaDQ0A
	G0iRW8mHUbrH38zN+2VgGcAoWea0W4hVIrl5BrYoQ6J6wW2QdJGq6bEODyJoz+n8
X-Gm-Gg: AZFdTZdkSjh1MmAOOrMvAne6YwmnJ8B4mlqbV7OSfpNk2LwZ+NVGNLyN1ABELboOI0e
	7esw4U2QO19Rw/1CosxJcPkPuyzNfMVokhINnF0qdXvqjIEs/balwt/QkaWuzmOKoLkIK+1HKLy
	bFgfE1mYnOOPRbEATczNtccqIFzUfcctxqPUU6vW+Nsnj1Usbpza9icFtop8HT9nnie1DmUvhbF
	ZHk4aH2Y/BGTyrxf4IfTxzQEMG1Dq9KxVaz3RbC31C4110getmtYIOF3VoB6jqJd9mgV9+Wn3Ut
	iPDwnq3wM2M4xMSns5xHJ/kRLf7+ZpCa9HirPeQdQMd7jvvy7mpy3jdPr31yfpLsGHQb2xdiCz8
	4+rF2cg34/XSleVnGFNk/E6msc+cdjCPjlJKMCqWsd+t2HfnTriRlDz6B294jNjsYDCc20rfPpw
	Gcle9c9cdwNwvQMsW4qGRxsJ9sgbbrSMz1cYajNCNBw3xDV9QJl84qvv8Yx96BvSh0IJnikYa7y
	HndZMPgI2+inDzXU+AmHs9hdqoLID3vqtoLqYtwD5xeT4n6QMnisPybWY/Ozzf+xgE=
X-Received: by 2002:a05:622a:1b9e:b0:535:8518:a4ae with SMTP id d75a77b69052e-55e99115e3amr39597941cf.61.1796987567808;
        Fri, 11 Dec 2026 03:12:47 -0800 (PST)
Received: from [172.17.0.2] ([172.174.190.224])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a7b4189sm14893711cf.29.2026.12.11.03.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:12:47 -0800 (PST)
Message-ID: <6b1bdaaf.a56822fe.28a2cd.9b2d@mx.google.com>
Date: Fri, 11 Dec 2026 03:12:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1761784135820583049=="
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
Subject: RE: Bluetooth: Periodic advertising and PAwR over MGMT
In-Reply-To: <20261211092645.139008-2-rolandschober1968@gmail.com>
References: <20261211092645.139008-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1761784135820583049==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239669/

---Test result---

Test Summary:
CheckPatch                    FAIL      7.54 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      1.62 seconds
SubjectPrefix                 PASS      0.57 seconds
BuildKernel                   PASS      28.27 seconds
CheckAllWarning               PASS      32.67 seconds
CheckSparse                   WARNING   35.19 seconds
BuildKernel32                 PASS      28.58 seconds
CheckKernelLLVM               PASS      30.04 seconds
TestRunnerSetup               PASS      634.90 seconds
TestRunner_l2cap-tester       PASS      16.46 seconds
TestRunner_iso-tester         PASS      12.08 seconds
TestRunner_bnep-tester        PASS      3.04 seconds
TestRunner_mgmt-tester        PASS      86.55 seconds
TestRunner_rfcomm-tester      PASS      4.51 seconds
TestRunner_sco-tester         PASS      5.55 seconds
TestRunner_ioctl-tester       PASS      4.61 seconds
TestRunner_mesh-tester        PASS      4.47 seconds
TestRunner_smp-tester         PASS      4.34 seconds
TestRunner_userchan-tester    PASS      3.20 seconds
TestRunner_6lowpan-tester     PASS      4.41 seconds
IncrementalBuild              PASS      88.73 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v20,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#131: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15079336.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v20,2/5] Bluetooth: MGMT: End an advertising command for its instance only
WARNING: Non-standard signature: Assisted-by:
#136: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#136: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 48 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15079337.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v20,3/5] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#268: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#268: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 1174 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15079340.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v20,4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#144: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#144: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 241 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15079338.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v20,5/5] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#153: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#153: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 472 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15079339.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RFC,v20,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions

1: T1 Title exceeds max length (81>80): "[RFC,v20,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1345

---
Regards,
Linux Bluetooth


--===============1761784135820583049==--
