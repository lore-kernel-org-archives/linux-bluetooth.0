Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541241;
	b=pw/sL1W0AcwOrBO2ZovuWLV9r6VBJOZKuTKAEObGcWUPeD/W/LWBG/fraEPAyUYBnbqX
	 G63LPNVTNJi9kV7nDL0kruvNmBJQYQSxebOJNn07m/LYvhj06cjA5dtFAXdfQum507feC
	 Jur1/vqt+N3H5T98Qlr48VIrlJn4e/lCJ0EceeXFfC6ooid17g2vccEVsBuEK2RdB9jkx
	 YVXTO4li+3CKiLSFMOlFHn0aOwrvQFTdvEh6+A4pBjl4x+dvlV4DtGu+MLtYVRUHNo8NK
	 6ro0FllKaka4nYDCw7RcdBX7h2a/TBj2mXaxshlMl//mjnq2wGp2k9kWT13p91vqavg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=1f71Ev3F0feYqUqX3QZ38uBLa+Q1tR0yyzgZvXebEzg=;
	b=zgblCi8VMHASDgWt63OgEPr14D8eql01rPkOyvxVJCvzYgkH7YVcaY88eINXhU8VKWfa
	 DnKcQ7t9gsclbHf6iqlrguYZtTcBx64wMNU7jCdewB+UbV6/2/N+LRyupY7RlYb4nju1t
	 BQUKwWhB6fiQUWkIHS7xZGVtowEr1jDTANwYhCbk1VjCllAFmbVExZGOLCKnxaw851M/T
	 N/0irxWzryiqoax5Ddmh1WMLb+0VVLsj9zIlQACw/Z4bZ4PoF0sDaj3aMUk6oveQSlnj9
	 W78OV2r5bpzoVomYcPHIxaZmagAcYWXeQB8QzL3BIolSVcXlzN9IeU6waCQVk6zhQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoeExDch;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60AD606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoeExDch
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-924912b2c25so53791146d6.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798541239; x=1799146039; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1f71Ev3F0feYqUqX3QZ38uBLa+Q1tR0yyzgZvXebEzg=;
        b=eoeExDch8oqLxaV3pkA/mmbk38oou26HOboOwWwjsIMbQ4DY+h+V3TEnirrlX8+0SG
         MFiLbdFy9BXEYnj2qmx/WCUMPKTlq10uvPniuXaLeGC1/BqFIT1jw0U0Tf6caUsJxSbB
         yEYUg1grAOh193gPc1iFeTD6djFlGjQqarOgeq31UGKP6ao1lTDc+bCPeSdtaWNVYydG
         WblgY2uBC2il4iX8wjCLw7XSI3bR1S9hkeua/+NmSBG05SrNDL+1NcHW3EKwxaE6lRgy
         /ceynBdLEJXa/6T48kUW+KJQr6il7/iT/j4Trbxd6ePnxIiCf9WdqGqFx/AKAlrhlfdD
         TYfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541239; x=1799146039;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1f71Ev3F0feYqUqX3QZ38uBLa+Q1tR0yyzgZvXebEzg=;
        b=yNpJF5OumW8cwYESAdSM1UhVi0zytSYPBWEfEhKbK3mAm10F3dRSrCpzuwpFmrUEdu
         EqWYxtJNWzASt13/qVwo4uGyX5tf+pZa13g4yTcppKNx6DfQFVCR1hs/vtMd2QKCSA6U
         hhvi2HW6mmUfW4QzqzC0ocqr6NruVIvOFHmD0hZHX/zu78/ETy1WLk+yFXhCGE4nnGY3
         rhINKsZF0xF7qHdxhdbiGWaBKPV9PT2SeA355FINrWYn4JdtT3pkxxCyADcVsaQpj2DT
         dcmRwgZEcDg4NKabI2NCR4Rgi4d191R32tWg4/88DFklvcIfYB1hu4MfNmtk5HBcR+32
         xPBA==
X-Gm-Message-State: AB4q+uEqSVVBQNpOHnt/HjznKRkfgMEMmdsKj1mspUrcN0Lol5ZQoM8i
	sVQyWRJmC8wmsgwGtSeyXg34e1+x2n0/peYBqUREI/9L81JaY9P88fu4BazH5FDy
X-Gm-Gg: AZFdTZdNgqHAK//CVMyvPEf6osPMChOrW5Xbl8ikydotY3UeOt7GKdZUNCuUArVKlZN
	3bxksuahS93tUb2xbK86M54P4EkjA45sv84u9RlYHCF92O1jeS/R9vLkz/OnF63k2ufaUXpiuJL
	F/maETmh0KzWK+Yx7iiTOPWKL20ZMZIMDAemy88W5fFY8r4rMQAf2MpfqnpFndUI4Dpr4+sOcya
	zGD4SgCBS47uNqe0XS7W/1JDacuqdMPlyXU0EWRkAI9qdCojoCbnZCdZpoYMfdmHkuGNyJFVboh
	JTF0mkWbIjKPl5LSXkobuKBApupq54EqNlfJfzy2BLVW+Ks7j5Gqz31znHmnLSp77mPEUIL+85K
	0LoGAx+CBPzGNAE6P3d7oLsx6OqGvhe5D5d2NygOyogFjv4k12D8YSc0dIrw5Ozbfw8LRdbuzp9
	NiOC6Wym1fIIS5V/NRUlb3xBrgNmmFlAJplHdqXhUz2iBB5vmMKAHBhdkks8waptG8ilDubdxf+
	rjdjXQAuT0qX33i66oNq36mHWjK0iB9bdhC6eGI/R7fdMh7gxgN2EzfRwfOONkmo0QkGeGuYgv4
	y14o2ASqX23A1yOhOTCjGkqpBPmAuyY=
X-Received: by 2002:a05:6214:6342:b0:924:ae4b:cc with SMTP id 6a1803df08f44-924ae4b02e5mr278552626d6.18.1798541239375;
        Tue, 29 Dec 2026 02:47:19 -0800 (PST)
Received: from [172.17.0.2] ([172.203.94.112])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm140902816d6.38.2026.12.29.02.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:47:19 -0800 (PST)
Message-ID: <6b338fb7.7d4c6358.3d750b.1f0f@mx.google.com>
Date: Tue, 29 Dec 2026 02:47:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0974640574900809823=="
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
In-Reply-To: <20261229055100.922426-2-rolandschober1968@gmail.com>
References: <20261229055100.922426-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0974640574900809823==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255884/

---Test result---

Test Summary:
CheckPatch                    FAIL      9.43 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      2.01 seconds
SubjectPrefix                 PASS      0.76 seconds
BuildKernel                   PASS      24.05 seconds
CheckAllWarning               PASS      27.38 seconds
CheckSparse                   WARNING   29.90 seconds
BuildKernel32                 PASS      24.07 seconds
CheckKernelLLVM               PASS      24.63 seconds
TestRunnerSetup               PASS      555.31 seconds
TestRunner_l2cap-tester       PASS      16.02 seconds
TestRunner_iso-tester         PASS      11.51 seconds
TestRunner_bnep-tester        PASS      2.92 seconds
TestRunner_mgmt-tester        FAIL      85.19 seconds
TestRunner_rfcomm-tester      PASS      4.21 seconds
TestRunner_sco-tester         PASS      5.18 seconds
TestRunner_ioctl-tester       PASS      4.31 seconds
TestRunner_mesh-tester        PASS      4.17 seconds
TestRunner_smp-tester         PASS      4.06 seconds
TestRunner_userchan-tester    PASS      2.99 seconds
TestRunner_6lowpan-tester     PASS      4.11 seconds
IncrementalBuild              PASS      88.18 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v6,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132117.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v6,2/6] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#196: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#196: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#325: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 1289 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132120.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v6,3/6] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#158: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#158: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 357 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132118.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v6,4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#139: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#139: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 162 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132119.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v6,5/6] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#175: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#175: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 505 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132121.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v6,6/6] Bluetooth: MGMT: Add the PA socket experimental feature
WARNING: Non-standard signature: Assisted-by:
#128: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#128: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 103 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132122.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: TestRunner_mgmt-tester - FAIL
Desc: Run mgmt-tester with test-runner
Output:
Total: 531, Passed: 529 (99.6%), Failed: 2, Not Run: 0

Failed Test Cases
Read Exp Feature - Success                           Failed       0.015 seconds
Read Exp Feature - Success (Index None)              Failed       0.015 seconds


https://github.com/bluez/bluetooth-next/pull/1468

---
Regards,
Linux Bluetooth


--===============0974640574900809823==--
