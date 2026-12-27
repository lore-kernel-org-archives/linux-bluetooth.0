Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373576;
	b=M5bGlP2YU0BEn2eJU+55/X/p6iOF/8fWp4yHCbAy2NwGQo+UmCLvfg2d21UAHWcSkDNY
	 kF7MJrxGv/CRL0gVVmm7pLdLVkE/TRre+LWZz8kmwrabb2kVpucP6pquJZm2BD1Kg8dPj
	 3v4aEqVtp26CV3hq8jZb9T8LtauDKwqKrd7dBRcdG1P78hO6KaXVgUq41htmS1edW50XA
	 T6MWHZqTGrV1R4O+vgXZaTMH2Mlz6Glutabbee96Xja0KFdsh9GLe1irbRrj76rJj225q
	 NFOQ3rSiDC4RKOQ1JjA+3wqGR5kdOoNCa1EU2bdPXzm824UUYMrGPJ91XYTQokiSJaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=lql+N6XabzV/S4eYBbSQpEjMr7FZTS4Yjnzoq8jQNFs=;
	b=vRvcIdw4wkSIlNIYyPu+iOMQ721GrUyMNzIbVnksjuLRq+z9f3NNc08/n7HxqkknLiiY
	 Zw2laBkGwPji27egi5rcvu84J6RAt5wMTJPMHD79o3fTV5hWwoKOTDiVoNOCq/ovPpuvJ
	 cLYFOBmATQM49sLXRJTHiNvCt7iaOv7OIGiVwC5nNrTN5TwQj/1RgEK7T1TBXoPuTA9ul
	 3yq9Zvk+hpkavOfg7yzo76oA1PU1t7mlHoytAxTteLlSxbTNqe30IBVBZYw88QblEEnDF
	 d/sHAoKK4Hcy8CMrSKsam5GyjuroUExw9bVs5n7/owVFq7DM7txdD2aZSa3UVaiElyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cc+aQ048;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3A4606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 12:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cc+aQ048
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so6959428eec.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 04:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373575; x=1798978375; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lql+N6XabzV/S4eYBbSQpEjMr7FZTS4Yjnzoq8jQNFs=;
        b=cc+aQ048h5WByDAV7D2rwO2Yeq7zQ1j5NHoyHjJXCFykGjlLbSqCoQ5g35l6SkgHBM
         q3FoJehNBCBMpckqOOUa3ljXTWklb0X6jfiyQCEYEExaRwU+bJibYzC5VHqfg62b5s9p
         hyYt0WW7DG6gOo5azmcaWJ5l6shE7Szm1hdJV76qg0ssNTMEFU5ibDrUQSkFxvHC2ndH
         Ce1tGYVKgXys4DjI1E95ecLXfU/3zW057avqYZ/qtovO5RHmmVBL1fFFHq3C11YkjoGa
         vnXMwIrJWZ+t2y9v/8JhNidXAT9b95aoL7t//rdC7RfZIVeCp9Rq1bjAXAIzSic817S+
         zNFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373575; x=1798978375;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lql+N6XabzV/S4eYBbSQpEjMr7FZTS4Yjnzoq8jQNFs=;
        b=Ce46LpKu0fG5sBqmQ6EoU8FZqGF1RijX25CmXGR7vt5laGUj/XUGBxwxlKQmZOF1n9
         97DeB1HWYhJfJcXbL7sXN2eRkPGQnv4jhIWrV0UP5RfEY+CwoJIEg1Q3OIl1HOTM4vYj
         yPIR43hjxw1OAD+4Lzwso1fBH0QuT1fj5/Yp5VfK/nFeqRJcdxI6VAbWhukvV3DEImUF
         /Wemm6j0vu/4sK7sp0k75fqmovP57avhw9yOJevLpdU824p9si/tZ5XzGiwZ2PDjg859
         LaE1psxqdTMhqBoXvJ0FRNFbUX2S94bd+OYuwSLDvoAIKxVj7T0FQ5yZevVEEe5fV+SZ
         fW+w==
X-Gm-Message-State: AB4q+uFzvcitr5UJXmfA3si9wQ3k+8k5zRF69QGiWb5zcTJzVuh/LOTr
	8+Vul/lw38zaUZdIWzr7sy32H4ZLztSXrJtUPRiACJGqslXZaBtA7IMt2NU8AA==
X-Gm-Gg: AZFdTZeJoHJ0wVlNLsYplH9DY9/ElNXyqPOci4WRg65+uxrWXQw7lM1bDPRp/auChmx
	Q0PSNVgLqar4GFmoNnDkJm1vpQNQMxAYsFg3EsmJFLt88nslWG+Cw1fe2IcbAkrlCAnzvOEMsyg
	ausc+Q4XwHu2vqCn0PUD26oZqJDh1tRn9x/3btk0/x+oXqdqLaRRqb2G2QfwerhmaxRvEWAnTgf
	hNJBlL7tCveDowyLtJL5TZwiAtZS03kZMibQxeG29x/MdToLwLhQwH64uWK/WRcU/TFAfzaOviT
	cX5wq6l92HCzfnAm1l9u9NegvnemnbciT6r1JbEnPpf6ycentB9l6/vK7T5Kz4TlLl0NiQS9BDl
	Fk27nW55Y75FcuSnlfAdi7F6pk3lzQspqsTEO4F9oKvNmSlBGOoEkgaQ+r4ucynchp4YwYC7i7C
	wNuRiclTUC5QeqOzu5Hh6VFKPJF8GQCx78oM9ipUaLNMr16YjEoe60A2var6EbQeccB0GYfE7S4
	yNzFtWiPKFQYDw56drKPbzDTEF0Kycx9d/MOA2Zsr8/Dow0V5ZMBuJnaZcqevBjZj5YKB1gEIOz
	imscvcjWTFjkU+eU2KhRoqMM7+iA
X-Received: by 2002:a05:7301:3c0c:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38b278d355cmr23027456eec.23.1798373574856;
        Sun, 27 Dec 2026 04:12:54 -0800 (PST)
Received: from [172.17.0.2] ([20.163.82.253])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm79316793c88.10.2026.12.27.04.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:12:54 -0800 (PST)
Message-ID: <6b3100c6.4f5aa1e8.19a52b.b675@mx.google.com>
Date: Sun, 27 Dec 2026 04:12:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8820515343718599053=="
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
In-Reply-To: <20261227102623.3485585-2-rolandschober1968@gmail.com>
References: <20261227102623.3485585-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8820515343718599053==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254672/

---Test result---

Test Summary:
CheckPatch                    FAIL      10.11 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      1.67 seconds
SubjectPrefix                 PASS      0.52 seconds
BuildKernel                   PASS      31.85 seconds
CheckAllWarning               PASS      36.27 seconds
CheckSparse                   WARNING   38.33 seconds
BuildKernel32                 PASS      31.99 seconds
CheckKernelLLVM               PASS      34.95 seconds
TestRunnerSetup               PASS      733.23 seconds
TestRunner_l2cap-tester       PASS      15.79 seconds
TestRunner_iso-tester         PASS      15.31 seconds
TestRunner_bnep-tester        PASS      3.01 seconds
TestRunner_mgmt-tester        FAIL      88.90 seconds
TestRunner_rfcomm-tester      FAIL      4.49 seconds
TestRunner_sco-tester         PASS      5.57 seconds
TestRunner_ioctl-tester       PASS      4.59 seconds
TestRunner_mesh-tester        PASS      4.36 seconds
TestRunner_smp-tester         PASS      4.21 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.36 seconds
IncrementalBuild              PASS      131.34 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v4,1/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#170: 
[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

WARNING: Non-standard signature: Assisted-by:
#173: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#173: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 2 warnings, 0 checks, 175 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15128720.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,2/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15128721.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,3/6] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#231: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#231: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#349: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 1218 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15128723.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,4/6] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#190: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#190: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 324 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15128722.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,5/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#139: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#139: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 146 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15128724.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v4,6/6] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#162: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#162: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 476 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15128725.patch has style problems, please review.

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
Read Exp Feature - Success                           Failed       0.029 seconds
Read Exp Feature - Success (Index None)              Failed       0.024 seconds
##############################
Test: TestRunner_rfcomm-tester - FAIL
Desc: Run rfcomm-tester with test-runner
Output:
WARNING: possible circular locking dependency detected
7.3.0-g18975d3913b5 #1 Not tainted
------------------------------------------------------
krfcommd/35 is trying to acquire lock:
ffff88800275d940 ((wq_completion)hci0#2){+.+.}-{0:0}, at: touch_wq_lockdep_map+0x79/0x1a0

but task is already holding lock:
ffffffff89b02f98 (rfcomm_mutex){+.+.}-{4:4}, at: rfcomm_run+0x344/0x4c70

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #4 (rfcomm_mutex){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
       rfcomm_security_cfm+0x4d/0x390
       hci_encrypt_cfm+0x136/0x680
       hci_auth_complete_evt+0xbd5/0x10e0
       hci_event_packet+0x82a/0xc30
       hci_rx_work+0x827/0xdd0
       process_one_work+0x8c3/0x1600
       worker_thread+0x619/0x1010
       kthread+0x3a6/0x530
       ret_from_fork+0x490/0x940
       ret_from_fork_asm+0x19/0x30

-> #3 (hci_cb_list_lock){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
       hci_remote_ext_features_evt+0x5c1/0xc80
       hci_event_packet+0x82a/0xc30
       hci_rx_work+0x827/0xdd0
       process_one_work+0x8c3/0x1600
       worker_thread+0x619/0x1010
       kthread+0x3a6/0x530
       ret_from_fork+0x490/0x940
       ret_from_fork_asm+0x19/0x30

-> #2 (&hdev->lock){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
...
Total: 13, Passed: 13 (100.0%), Failed: 0, Not Run: 0


https://github.com/bluez/bluetooth-next/pull/1455

---
Regards,
Linux Bluetooth


--===============8820515343718599053==--
