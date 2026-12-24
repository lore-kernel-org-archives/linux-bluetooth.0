Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079874;
	b=ITxi5hIwDKzvJ63qLCDwCABGDe8+1Gv1i1xjk6rFmjjfJYeqtNIoWXnK4kcTXcLh8XIh
	 wo9ezhivuiAl/94j7KlTvMSxPf2/B1S5vwnS4fpfnUqZcy673Jk/HWuoT+GlDMlJqHjHA
	 bzCUwQksuK97RGZ5wsDAm9ZvsMgGSX5Oia0L7LFqugz/MbYrxxQnpnEyYbBKE2nJEhCbj
	 IwsP/6xwQi+9181evC5AHC/XictDiVLkWml6/dbUv5Z0Nvy+HRcn84Gxbo7PJd9HAlO+u
	 nASLTe5u/PTJ3TKbwPcT7Kw+juThAYpzwKUHX7mmmUeIqRPgtouyHEIiEuUthOQhcPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=K2X2kNiPI1oPBNqYy06/8XkBRITn3QaNIy4fr3dVDqM=;
	b=w9sSboS4SdnrtLvxEtwllu/7qSJ8nTgYvz4J1iyu6L0xVTh8mnV6g9EfDEQ887C+JRHN
	 zgzPf1CNktR+fNneM17ybro3ysCPgJnRYIpTbxaR/FW/SgOM5vBevGN0qz9IupSR6zjDp
	 ZvaVVxO7x1RrCn89RHFIhQ11sPjepR9HdkO9zr5MbvvJzNyNNak+0ypIJVX3jQWT6HPX/
	 N7OaCvso3HgB1tZ6r6+7wgV1D9FWNVDHGzvFmzyNKw24+v+2IdsT602RFqerEGB3VJnf3
	 THIPN8HBruF8l+I1n09HoVq8nRPdfAXGGLzuj6V+HTcOhAOL3NRe35UI51FoqIyU8Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miiUGUl1;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF573606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 02:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF573606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miiUGUl1
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952c36154ceso232255285a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 18:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079873; x=1798684673; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K2X2kNiPI1oPBNqYy06/8XkBRITn3QaNIy4fr3dVDqM=;
        b=miiUGUl1Xn1PV9BjsWuLcKJYXTrmCGYVTOrr9jl0Y9NcnN31DZ00cOvEaXKw63QAe1
         SMF9gU5wLwTa/M0gd5rSSAs21sNA0HmJf2unzuhDwz1THhNixH+o/51/xnuf0w0kCecl
         f3AIvPB1bQNi9uKyx7+i9Nw7/jQ8eGdP5WvjiY6z80d9pd4qSvYG2/3o/2CDu7lX4zir
         HyG033BIwnzihsXHcGHcn+JclGbwDpPuG+xgB5DuUBt31Gt9yOdXIlIyCKqCbnwSwh09
         yqgg90XvmQ7FyTTQHU748ZFySCR4O4DwmIj1QU7zsIUbQDg7xJdbDIss5H9empSN2PGl
         SXQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079873; x=1798684673;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K2X2kNiPI1oPBNqYy06/8XkBRITn3QaNIy4fr3dVDqM=;
        b=guXOr0TyZrFDqW/ZR/C50o6f/C6k4fQaUZBd6pPQm886f+rwlLa5SHJa3v24V67XQX
         +rH3q5Uyt4o44oWbgB1yJnP7uBHu+Zp8ioktamMzRW3qhiqK60KFOeuUI9B4rlristcB
         uXVygDO2uqC9PdFtwMa1xGTW3IuoCjjYIR6EzqTJf4muRDXyHxmB/wBcGBCsym6AO+/z
         FqH6RozPGGzqkj//EUUhMwYRFDYtV88H7SBpqWVgnNdL/Hj0yGPbJU8+dBFPK3V9ZeC9
         WRNEQYDBon22+sDH2Dgu9rEPZ6m4FrcokGxk1VWqGQY+qBzYOIvOGbwZ7LDCz6KqcJM0
         /FVQ==
X-Gm-Message-State: AB4q+uH/3a7rQ+Y4iY6zHXftOlJUInR9+ckOh2mZThGqoaCG9Ma8hvG5
	UStGli8knj7NJc0Ydolo5HchlLLAzEsBKfGLnhxANyvPh4ubOC5+SDK/9BllFg==
X-Gm-Gg: AZFdTZftHXBmSbcMHexxLDjZSFZ5JmNdWJrTE0Z71hUibD5cDqDi+C59+LlAe2B94dQ
	MzCzX7eHHpq3ypLX4rYBUWjm+FQbvYGP6uvQMyZsYjSkMmIBFo+i+4QsLzGqyP/i2a2kx+tKudo
	ctdlW9ByqFZdKTNNkzpFMQddlhC730JjNqTy3LtrJnAyRKvInQQFj04ygeO5GyATIldY9yPSjEo
	YFQ1qitRQ12K3bj46Xy2AEuhKiXte7Cjv07RWV/0qzKQV5w0vukgA4fzFYP/0Yqpur8umtP4Dyk
	O9bWvnVOS1X0m/zH/Ts9n1S5D2SDO5wGuj73mePOQwqDM8Zf5iBe+E/Ru6vYgyn1bGETaH6yubj
	ySB4do8mSNyaWct2kGA1fLIjypmZDOGJ05Jl9LyY2L1bJHUVzkFoVmznljLX1k8LX4cN/8sZGL1
	mS5E7GyO1gLzz/0iccKRjbu0MoY2bqhBp6cqiKqYy9ha9Jw1mywybDfD95sQt6xAEUNLBXt1Mif
	AXTFqgIsdgSngly9umPMTq5VeBaAH6m+o6m9ApWaRisa3yqQLLRgT3vMEroFTMcW1CjYcxc7u+b
	hQsjHu45/A==
X-Received: by 2002:a05:620a:3f97:b0:94b:5af:3200 with SMTP id af79cd13be357-95628aacf89mr1408026985a.2.1798079872930;
        Wed, 23 Dec 2026 18:37:52 -0800 (PST)
Received: from [172.17.0.2] ([48.216.220.17])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95316516c2dsm1025862185a.10.2026.12.23.18.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:37:52 -0800 (PST)
Message-ID: <6b2c8580.126b5116.121fdc.3d02@mx.google.com>
Date: Wed, 23 Dec 2026 18:37:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5030065782127827546=="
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
To: linux-bluetooth@vger.kernel.org, wmartindale@gmail.com
Subject: RE: arm64: dts: broadcom: bcm2712: rpi-5: Pass the Wi-Fi and Bluetooth addresses
In-Reply-To: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
References: <20261223-rpi5-wifi-bt-address-v2-1-59039f70c480@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5030065782127827546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252643/

---Test result---

Test Summary:
CheckPatch                    PASS      1.33 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      0.67 seconds
SubjectPrefix                 FAIL      0.25 seconds
BuildKernel                   PASS      27.30 seconds
CheckAllWarning               PASS      31.11 seconds
CheckSparse                   PASS      33.17 seconds
BuildKernel32                 PASS      27.85 seconds
CheckKernelLLVM               PASS      27.51 seconds
TestRunnerSetup               PASS      642.05 seconds
TestRunner_l2cap-tester       PASS      16.30 seconds
TestRunner_iso-tester         PASS      12.75 seconds
TestRunner_bnep-tester        PASS      3.13 seconds
TestRunner_mgmt-tester        PASS      87.46 seconds
TestRunner_rfcomm-tester      FAIL      4.47 seconds
TestRunner_sco-tester         PASS      5.50 seconds
TestRunner_ioctl-tester       PASS      4.57 seconds
TestRunner_mesh-tester        PASS      4.41 seconds
TestRunner_smp-tester         PASS      4.34 seconds
TestRunner_userchan-tester    PASS      3.18 seconds
TestRunner_6lowpan-tester     PASS      4.39 seconds
IncrementalBuild              PASS      26.87 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
##############################
Test: TestRunner_rfcomm-tester - FAIL
Desc: Run rfcomm-tester with test-runner
Output:
WARNING: possible circular locking dependency detected
7.3.0-g4d9c63b58189 #1 Not tainted
------------------------------------------------------
kworker/u5:2/72 is trying to acquire lock:
ffffffffad702578 (rfcomm_mutex){+.+.}-{4:4}, at: rfcomm_security_cfm+0x4d/0x390

but task is already holding lock:
ffffffffad6dc598 (hci_cb_list_lock){+.+.}-{4:4}, at: hci_encrypt_cfm+0xce/0x680

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #2 (hci_cb_list_lock){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
       hci_remote_ext_features_evt+0x5c1/0xc80
       hci_event_packet+0x82a/0xc40
       hci_rx_work+0x827/0xdd0
       process_one_work+0x8c3/0x1600
       worker_thread+0x619/0x1010
       kthread+0x3a6/0x530
       ret_from_fork+0x490/0x940
       ret_from_fork_asm+0x19/0x30

-> #1 (&hdev->lock){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
       hci_release_dev+0x15c/0x1190
       device_release+0xca/0x250
       kobject_put+0x151/0x2f0
       device_release+0xca/0x250
       kobject_put+0x151/0x2f0
       l2cap_chan_put+0x215/0x2a0
       l2cap_sock_release+0x1e1/0x230
       sock_release+0x60/0x160
       rfcomm_session_del.isra.0+0x141/0x1d0
       rfcomm_run+0x6e1/0x4c70
       kthread+0x3a6/0x530
       ret_from_fork+0x490/0x940
       ret_from_fork_asm+0x19/0x30
...
Total: 13, Passed: 13 (100.0%), Failed: 0, Not Run: 0


https://github.com/bluez/bluetooth-next/pull/1440

---
Regards,
Linux Bluetooth


--===============5030065782127827546==--
