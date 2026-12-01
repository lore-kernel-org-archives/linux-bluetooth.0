Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108557;
	b=iu2LeTra1jFvV633Ne4FoDVa0vjxkfiQFkip+oNnFnltMG5vUixCz+NCdo5IKJxm6I1A
	 seKXORCT8X9guj1pR9EuErbZbYPGFvltVPye5g0fFlutMXwi8uQWe2DOBNggE4VAIuwAJ
	 oSzEdXE+/akQPAHrDVIQNMMqyc4bfLO0fPd8Ld2r5SAYmv/t24++WsKmblRWVEnEYabdN
	 zTR+Yk+NECLPQxcABWV9vzJrTpbrNWKpSoEjBffQUYC4bFtqxT+emlz+J7KChH8gT6OeF
	 jSarP41lEKbYDIGKfRMt+KBLKTQfCV2trTkj4813qm8xLvGQq2v3lSlzEML51EIn/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=2iTuW4RBsisFgkOTBW5sTATutSyynhGIYb7nl6YTMz8=;
	b=WAc7d5OPKqLHJDVy4RUESXTmok9AGm/VCLx3Q1/kMqtqo8vbUCBpK3bePdCzs7ZhqRFu
	 OhszjXt/mKjQZaTGDrVjtyeQQtMHmuJ1WuAUEThDjTdG5o2qO7Dnp/54Oywzm56Na+syS
	 6ZxhtiZtJRqArQAmBstbvhi5XtQkfWQXiZ6iiZu7N1USpQSMYU06Q4f13xVdW9zCPqpjz
	 MGC92dMBVjsLAm8+tULhCwPX+kLkpGNDw1+h+JmHafPH5u3afjFDJm/Wn79ltsT5JqklY
	 rybE9v4HXGXbVUIVeUWMj8ZhpIJsZMZTjUeqPwjb1kHr00JXs6QpX4eD8bndLqHryXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDBGg155;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDDA606A339
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 07:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDDA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDBGg155
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6df7f544919so6639389eaf.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 23:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108555; x=1796713355; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2iTuW4RBsisFgkOTBW5sTATutSyynhGIYb7nl6YTMz8=;
        b=kDBGg155AdDl0arAQOrvQ6NqCWX/hL3gwjDfvrrp7d1M1513/N8Jm8GjZlLRCpa0s6
         kVmvGS6MwNlr4wcIh28w7ciMEqEEI6lcGcEenMHJK3a8ZYMSwlFEUe/Q3UARXO0mgYEW
         Xvi8ddUGlrW58WOgCuWxtD8H3oDRT4o97/1W8VzIRW7YCiVi9Wqq5LSjTQ7TTsv/oSBC
         QXRKmwbpGur4SpNECMgKlK5bjhT5MPZlteV0OiPsIrFwrkmJSsKxyfWZIIYAkzaIv1ya
         vbWU2GKVFPT/Z1iitKpuaxVjZ2iV95IpvaCb05bM4chrhrjmOJ5HhMs3sgbdb9BGGgNS
         ToSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108555; x=1796713355;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2iTuW4RBsisFgkOTBW5sTATutSyynhGIYb7nl6YTMz8=;
        b=yn5r3SJJUEiZjPsMpGxsm+ouEWmGoe2Ynm0C8IVONt0bAKblttw2CXTXweePoAgqsM
         3FdzGpK9myHd/xlZVmWcYXLrRFqxwqDRpE5+EZfxvDORUykFr07fG8TQwXehDq/51xFA
         HIJ4ideKZ7OmmBPy3QEN4hTOY4j3D4EVGO3uWHPV2oPS7jUeqf0D05j3rUG77he8hdRi
         qXH/EBpc0iasxqthXs63E+c0AY0Hq+FG4RGG2BqEbCzJNXcOTzVI33up++qqW88GM1ZV
         uY5m48YJJ7tZq8JQnuqG4kODWrHfR8648xi/ouqxYrgHIZROfFG/PR32VB+/GmyB15HF
         MVHg==
X-Gm-Message-State: APuU4Z9eEFrzYvJl5DKezyT7Zx+/Tj4N0kAWhtGbRbEy59pIQlLYBlS9
	jUKoRyd5dQXiYk8XqKOI6QsNfG2h9fAKtZWEief9KCY768fX0sepEwr2ivzKYA==
X-Gm-Gg: AZFdTZeUUH7GxfpoWfOgrIgcm+BFFgNX9bU3xhmcS8EZ2F98pwz0zECM+vc6oj5wCEH
	PsomFpfrsQOIAnE3N/C6DoL8/M9df7Oy8qhrAKYHwV3SRgfT04We8djCkFM7bGDHaoyunkmBPJl
	bubiTZv+2wvgKBNnU4l69u9T5fF52vnZ8KO950yjEcP6G/lHb6jr+cay3R+OnrwpLhxprWSgwZ9
	R9BOkdYcYiZiEtjuES+4Kh0gRYhCzY97BcQZLRoagoS1oJN7aQxJVjC9jRAAFwBiP0X40jrvZQj
	CCByQfm0e/wu/VFNai5yMUX96mP6fHHURl0tk4Z1MX7OIcB302exQwnoJz/17c3W/jVsfPW4fjK
	sNy2zx78hkEvEBcEc+KbfBQjJEmxD4ESTW84Ua6b7Fh2Q9AMBT6IqonFGpJH4bjnnTrqYWf8HhL
	f5e+WvV7vcNRsy4gxoH/yqhZVIEk3+sEbsH0OCn2J0LGf8qBL0Up/QfwC1EBKMWFHYZRDuEQN+w
	fWlAsCRBfURa5imdZgHCsIWZeXy8ZgRvG8S5loNt1ERTDmnJz75CSVvHHFXYITDng==
X-Received: by 2002:a05:6820:1391:b0:71b:8969:9d1d with SMTP id 006d021491bc7-71b8969a594mr15376031eaf.31.1796108555436;
        Mon, 30 Nov 2026 23:02:35 -0800 (PST)
Received: from [172.17.0.2] ([172.149.40.108])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b38015c46sm24682974eaf.4.2026.11.30.23.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:34 -0800 (PST)
Message-ID: <6b0e710a.c09ca8f0.17909b.b273@mx.google.com>
Date: Mon, 30 Nov 2026 23:02:34 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4297763147114815296=="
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
Subject: RE: L2CAP: Fix channels being established with insufficient security
In-Reply-To: <20261130211228.621145-2-luiz.dentz@gmail.com>
References: <20261130211228.621145-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4297763147114815296==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227296/

---Test result---

Test Summary:
CheckPatch                    FAIL      4.68 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       FAIL      1.51 seconds
SubjectPrefix                 PASS      0.50 seconds
BuildKernel                   PASS      30.36 seconds
CheckAllWarning               PASS      34.18 seconds
CheckSparse                   WARNING   37.28 seconds
BuildKernel32                 PASS      30.36 seconds
CheckKernelLLVM               PASS      32.78 seconds
TestRunnerSetup               PASS      702.45 seconds
TestRunner_l2cap-tester       FAIL      14.49 seconds
TestRunner_iso-tester         PASS      12.79 seconds
TestRunner_bnep-tester        PASS      3.19 seconds
TestRunner_mgmt-tester        PASS      87.84 seconds
TestRunner_rfcomm-tester      PASS      4.47 seconds
TestRunner_sco-tester         PASS      5.60 seconds
TestRunner_ioctl-tester       PASS      4.66 seconds
TestRunner_mesh-tester        PASS      4.53 seconds
TestRunner_smp-tester         PASS      4.39 seconds
TestRunner_userchan-tester    PASS      3.26 seconds
TestRunner_6lowpan-tester     PASS      4.48 seconds
IncrementalBuild              PASS      42.04 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v9,1/5] Bluetooth: hci_event: Disconnect if the encryption key size is not valid
WARNING: Non-standard signature: Assisted-by:
#136: 
Assisted-by: OpenCode:claude-fable-5.2

ERROR: Unrecognized email address: 'OpenCode:claude-fable-5.2'
#136: 
Assisted-by: OpenCode:claude-fable-5.2

total: 1 errors, 1 warnings, 0 checks, 14 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15039127.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v9,2/5] Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused
WARNING: Non-standard signature: Assisted-by:
#147: 
Assisted-by: OpenCode:claude-fable-5.2

ERROR: Unrecognized email address: 'OpenCode:claude-fable-5.2'
#147: 
Assisted-by: OpenCode:claude-fable-5.2

total: 1 errors, 1 warnings, 0 checks, 148 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15039128.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v9,3/5] Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted
WARNING: Non-standard signature: Assisted-by:
#142: 
Assisted-by: OpenCode:claude-fable-5.2

ERROR: Unrecognized email address: 'OpenCode:claude-fable-5.2'
#142: 
Assisted-by: OpenCode:claude-fable-5.2

total: 1 errors, 1 warnings, 0 checks, 16 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15039129.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v9,4/5] Bluetooth: L2CAP: Fix accepting channels with insufficient security
WARNING: Non-standard signature: Assisted-by:
#192: 
Assisted-by: OpenCode:claude-fable-5.2

ERROR: Unrecognized email address: 'OpenCode:claude-fable-5.2'
#192: 
Assisted-by: OpenCode:claude-fable-5.2

total: 1 errors, 1 warnings, 0 checks, 375 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15039130.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v9,5/5] Bluetooth: L2CAP: Don't offer deferred channels before security is met
WARNING: Non-standard signature: Assisted-by:
#147: 
Assisted-by: OpenCode:claude-fable-5.2

ERROR: Unrecognized email address: 'OpenCode:claude-fable-5.2'
#147: 
Assisted-by: OpenCode:claude-fable-5.2

total: 1 errors, 1 warnings, 0 checks, 35 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15039131.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v9,1/5] Bluetooth: hci_event: Disconnect if the encryption key size is not valid

1: T1 Title exceeds max length (81>80): "[v9,1/5] Bluetooth: hci_event: Disconnect if the encryption key size is not valid"
[v9,2/5] Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused

1: T1 Title exceeds max length (87>80): "[v9,2/5] Bluetooth: L2CAP: Fix rejecting all Enhanced Credit channels if one is refused"
[v9,3/5] Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted

1: T1 Title exceeds max length (87>80): "[v9,3/5] Bluetooth: L2CAP: Fix leaking sockets released before their channel is deleted"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: TestRunner_l2cap-tester - FAIL
Desc: Run l2cap-tester with test-runner
Output:
WARNING: possible circular locking dependency detected
7.3.0-gb6722be76ce9 #1 Not tainted
------------------------------------------------------
l2cap-tester/35 is trying to acquire lock:
ffff8880019eb240 (sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP){+.+.}-{0:0}, at: l2cap_sock_kill+0xdc/0x230

but task is already holding lock:
ffff888002a8a508 (&chan->lock#3){+.+.}-{4:4}, at: __l2cap_ecred_conn_rsp_defer+0x6f7/0xd20

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #1 (&chan->lock#3){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
       smp_conn_security+0x2cf/0x770
       l2cap_sock_setsockopt+0x1c63/0x2400
       do_sock_setsockopt+0x93/0x1d0
       __sys_setsockopt+0x9f/0xf0
       __x64_sys_setsockopt+0xb8/0x180
       do_syscall_64+0xaa/0x520
       entry_SYSCALL_64_after_hwframe+0x74/0x7c

-> #0 (sk_lock-AF_BLUETOOTH-BTPROTO_L2CAP){+.+.}-{0:0}:
       __lock_acquire+0x1532/0x2760
       lock_acquire+0x106/0x2d0
       lock_sock_nested+0x31/0xe0
       l2cap_sock_kill+0xdc/0x230
       l2cap_chan_del+0x175/0x7f0
       __l2cap_ecred_conn_rsp_defer+0x804/0xd20
       l2cap_sock_recvmsg+0x889/0xaa0
       sock_read_iter+0x40c/0x500
       vfs_read+0x7b5/0xd10
       ksys_read+0x17b/0x200
       do_syscall_64+0xaa/0x520
       entry_SYSCALL_64_after_hwframe+0x74/0x7c

other info that might help us debug this:

...
Total: 144, Passed: 143 (99.3%), Failed: 1, Not Run: 0

Failed Test Cases
L2CAP BR/EDR Client SSP - Success 2                  Failed       0.022 seconds


https://github.com/bluez/bluetooth-next/pull/1262

---
Regards,
Linux Bluetooth


--===============4297763147114815296==--
