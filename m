Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324538;
	b=RBTBoBxVaCHf9vkDraE9ulygOdVsYbpkf89Pj2mYffR/82MFJYGP/jlwqz8UWRCJSjg5
	 Iob305vyExEZTHk5phSmJ5H3503NBUP1tp69sd/4DrrcPogQMeYiVk880UDKX7AxJJmCp
	 TyGPTG2DN0XLRtePRJdgNZQN2WMdCT99tLlNjyytU1ocTGybcS8lSWFCbvns3mX1dVIH7
	 aJYDSh7Wl6+rYAT//4BcRZix9/PzkRf0R/ajCzazZU+1iBfBp86KkUB4NwQi8CADFb4Ct
	 oxWqeHG5YkWLkxGUi1eem+D246+yfJGTxTT9aKBCWUydqglN3mxj/xNGcg0G4yp7g7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LH+Y0AadkbTYsD4zW1rObno0JhQwS9RAIjGFKZbyeeg=;
	b=Sh8rvwT/GVfKRM+whtXV12T/zQv54PcTaxD5yhtpLRSTFCq5nhO6HWY9m7bcP+a6lXBU
	 SO67errJvv7T4plG3eLxSWwJA/1afsnv/F/OReWqcdwb9QOq1GaS8YEmjP7IA5NYMZjhw
	 7QCRWvnTpGZw//ualdHWfOM7HLyoCU5ZUS8h8tVI+QH/UcbBy4qSXOySJHhNbkMhOTi6j
	 Q/jO01KiHLQVi6CC/ZWEJviTsz82btYcZLrS2r7tP3ky67trOFYubK8uq0tJ9Hect5RX7
	 S4NdeYD0yZvcF+V+zKtqRiEHyZUPELoIWaOW6iCJ5yRlwus2LTJJ+QIM02DOqjpge6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXuK+x41;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58962606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58962606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXuK+x41
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so522342c88.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324537; x=1797929337; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LH+Y0AadkbTYsD4zW1rObno0JhQwS9RAIjGFKZbyeeg=;
        b=rXuK+x4166w/QiBX5d9IY04o7fFNcpuvPVkxBKfqUm24b14Ye4GBttGJ6LFQMWSfS/
         xo66fG/D6ytSeHeOMiJq4dtdlNMArjLgA8MbRkSWNmBU/onoHbx7HpjJJLJeNllzbdUJ
         a0vsRBUCDsIiHkcDNii8LuWuk8TgoM9ElX1KRmFcm/AW3Th6xg1WdpqK/mCU5cASrCwQ
         aYAxSs6dE6+l1VBTqI13JzdgYm6jSoF/hVHKPQvGs+fADLwoR+35vENBXOIT9PiXGYmR
         0jvORY1+WWV7bqLBxzQ6DQohotqg6TT+jMtVBACQ2gj8CloobhjRLDhfGoXa95vs4rhV
         6+yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324537; x=1797929337;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LH+Y0AadkbTYsD4zW1rObno0JhQwS9RAIjGFKZbyeeg=;
        b=MRWaTmPv+YxlghCQfGt2I/8RzCy6YK9XgQH1Srs71uluJVQt4qV2xB2l67XObtyAud
         nJytdW5wGW30s7i/rx5k+bS1BY9UA4pOoQuBWA42dR5L+t6sImariTAXJhRhbfIsYke4
         ZSFTNp6ggr/WIIg79F2ZrZwMwG+5YKqTcjZojPyvkLnhvkCpSGItTOgqTakZm4XQMm1f
         o/dPZfoCdKtMuyOjc3JYByk3P8Nf8lSmNuUoTHtGNJP+SPM+36hJ0jcdpQ2qs753EUo2
         JXADaQn7EpKir0DHww8hpBjfLnPqcj2ejkKJNgp4zGTn+i3+EqlV1Cya0MfLXf/RpQnq
         xfvA==
X-Gm-Message-State: APuU4Z9hyRkwJBPBQCp6YUY3PE28zonALdV3VQwcZLZAQb6eDeIF7NbI
	P33faCJr+N2Hwf1xAgOYbhqUvtYP+0Hov1QUFsTUYQeu6tqAZFIVplzE3cZNaQ==
X-Gm-Gg: AZFdTZcFyHSIJ29zsnyBF11rOT2AYqFtbVOm8/uusytZ02wPzpP8vjU6FVAR8l9KBYv
	Mk/3JVV1yNEBiNz1fIVLv6w+IsoAnuLzWBymj8rUcxZwsYK+83Ka25QEuK8fr6kkknBsd9hccOQ
	68z10RWa720VwSGuKFNnNqPETwcangzWxBK94yNhKrgjCbct/tcqvsqlNRIbdoIIUaCM3Cs7Lsg
	+ChBgZ9BlU5f7L580NEgeW/nGz4aQVatPzXy62YRK/axI4++gL4zuaduxpg+bHfmegVKsWlOcoa
	DwNTSITZz8Gg/HwrDSdLv95mO1hOPIgfA91sRPZA4w60ZQre4pWdW7BJWK3vUnMz7bnr9GKA6yz
	I8zdPsiZo++45H5emIwHhjimJ23xIEKd/Q0ZgdT0oaCW4LwbTcKGDM1XckmfQ6gsdFwFD4uNV+y
	0SX59ubEBFPKTsN1Bs4f4FfQsVa5t/Sorkhfz5z6obPfrOMCJSeI6ig4IeA/iCkNe/J6egvwo7G
	SooGbq9Cja+H5Vi40sSJ1wrqK0X/pynfxarnbcH5Ihl7nSugl8IH8gJF4OLXAU=
X-Received: by 2002:a05:701a:ccc9:20b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1b783bf761cmr1250493c88.22.1797324537327;
        Tue, 15 Dec 2026 00:48:57 -0800 (PST)
Received: from [172.17.0.2] ([128.24.163.81])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm2773472c88.2.2026.12.15.00.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:48:56 -0800 (PST)
Message-ID: <6b20fef8.fa539071.28f66f.7da8@mx.google.com>
Date: Tue, 15 Dec 2026 00:48:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5376288765031868236=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: Fix discoverable timeout handling
In-Reply-To: <20261214204841.1369990-2-luiz.dentz@gmail.com>
References: <20261214204841.1369990-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5376288765031868236==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243449/

---Test result---

Test Summary:
CheckPatch                    FAIL      2.34 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.75 seconds
SubjectPrefix                 PASS      0.23 seconds
BuildKernel                   PASS      28.22 seconds
CheckAllWarning               PASS      31.51 seconds
CheckSparse                   PASS      33.91 seconds
BuildKernel32                 PASS      28.09 seconds
CheckKernelLLVM               PASS      29.69 seconds
TestRunnerSetup               PASS      655.33 seconds
TestRunner_l2cap-tester       PASS      16.70 seconds
TestRunner_iso-tester         PASS      12.82 seconds
TestRunner_bnep-tester        PASS      3.10 seconds
TestRunner_mgmt-tester        FAIL      87.81 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.52 seconds
TestRunner_ioctl-tester       PASS      4.55 seconds
TestRunner_mesh-tester        PASS      4.43 seconds
TestRunner_smp-tester         PASS      4.32 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.42 seconds
IncrementalBuild              PASS      46.24 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v1,1/3] Bluetooth: hci_sync: Preserve errors enabling legacy advertising
WARNING: Non-standard signature: Assisted-by:
#126: 
Assisted-by: OpenCode:gpt-6.3-astra

ERROR: Unrecognized email address: 'OpenCode:gpt-6.3-astra'
#126: 
Assisted-by: OpenCode:gpt-6.3-astra

total: 1 errors, 1 warnings, 0 checks, 8 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15090671.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v1,2/3] Bluetooth: hci_sync: Cache legacy advertising data after success
WARNING: Non-standard signature: Assisted-by:
#126: 
Assisted-by: OpenCode:gpt-6.3-astra

ERROR: Unrecognized email address: 'OpenCode:gpt-6.3-astra'
#126: 
Assisted-by: OpenCode:gpt-6.3-astra

total: 1 errors, 1 warnings, 0 checks, 27 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15090672.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v1,3/3] Bluetooth: MGMT: Expire timed discoverability on suspend
WARNING: Non-standard signature: Assisted-by:
#134: 
Assisted-by: OpenCode:gpt-6.3-astra

ERROR: Unrecognized email address: 'OpenCode:gpt-6.3-astra'
#134: 
Assisted-by: OpenCode:gpt-6.3-astra

total: 1 errors, 1 warnings, 0 checks, 123 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15090670.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: TestRunner_mgmt-tester - FAIL
Desc: Run mgmt-tester with test-runner
Output:
WARNING: kernel/workqueue.c:4570 at __flush_work+0xa69/0xd70, CPU#0: kworker/u5:0/760
CPU: 0 UID: 0 PID: 760 Comm: kworker/u5:0 Not tainted 7.3.0-g6c542ce0312d #1 PREEMPT(lazy) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
Workqueue: hci0 hci_power_on
RIP: 0010:__flush_work+0xa69/0xd70
Code: 18 e8 3b 57 4a 00 48 0f ba 2b 03 48 8b 54 24 30 44 8b 44 24 28 44 8b 4c 24 20 8b 4c 24 18 e9 bd f8 ff ff 0f 0b e9 bc fc ff ff <0f> 0b e9 b5 fc ff ff e8 0b 33 7e 01 85 c0 0f 84 76 fe ff ff 80 3d
RSP: 0018:ffff88800282f938 EFLAGS: 00010246
RAX: 1ffff1100051a134 RBX: ffff8880028d0988 RCX: 0000000000000000
RDX: dffffc0000000000 RSI: 0000000000000001 RDI: ffff88800282fa50
RBP: ffff88800282f9a8 R08: ffffffff9cc633c0 R09: 0000000000001272
R10: ffff8880021c1800 R11: ffffffff9d42a018 R12: ffff8880028d09a0
R13: ffff8880028d0ec0 R14: ffff8880028d0130 R15: 0000000000000000
FS:  0000000000000000(0000) GS:0000000000000000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007deea3743000 CR3: 0000000001c62000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 ? __flush_work+0x725/0xd70
 ? __pfx___flush_work+0x10/0x10
 ? __pfx___flush_work+0x10/0x10
 ? __pfx___cancel_work+0x10/0x10
 ? __pfx___might_resched+0x10/0x10
 ? __pfx___might_resched+0x10/0x10
 ? lock_is_held_type+0x84/0xf0
 cancel_delayed_work_sync+0x96/0xd0
 hci_dev_close_sync+0x38e/0x16d0
 hci_power_on+0x230/0x590
 ? __pfx_hci_power_on+0x10/0x10
 ? process_one_work+0x861/0x1600
 ? process_one_work+0x777/0x1600
 process_one_work+0x8c3/0x1600
 ? lock_acquire+0x106/0x2d0
 ? __pfx_process_one_work+0x10/0x10
 ? rcuwait_wake_up+0x1d/0x180
 ? lock_is_held_type+0x84/0xf0
 worker_thread+0x619/0x1010
 ? __pfx_worker_thread+0x10/0x10
 kthread+0x3a6/0x530
 ? __pfx_kthread+0x10/0x10
 ret_from_fork+0x490/0x940
...
Total: 531, Passed: 531 (100.0%), Failed: 0, Not Run: 0


https://github.com/bluez/bluetooth-next/pull/1377

---
Regards,
Linux Bluetooth


--===============5376288765031868236==--
