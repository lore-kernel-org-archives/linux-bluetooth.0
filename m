Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827812;
	b=00cYisX/n1qfEe5T4dzhBdpZaKnVTbi/UFATgpwuyL0fVAlztivI/aiAcw7hmwccfBhP
	 WzTIuJydhxAwtPNovLI5DRwLm+fCCNGClk96RtG2/MDmMPKf2Espb1tovt4/fHjdcLqSm
	 RVu0ZGgWoZPLnqoxy9OlwdDSsVv2V2dypMrepmZjz4lyyGl1zn3tQe3YRhlkDmluV0Z1H
	 EL+vBwUBC+X8BLWo5anHwj6SgvlijX2czWc56D1qYhe2unoqZk1YpOWo3fXQdYqzJBBFB
	 CtzRmTDnA2iUpagmVOWz/wTR9uh6Z46o9gp5jVfSJ+yc5sjBcRgmCMKMF9V/JIjZhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=H/AyoweQssqqZrLvq3Qa7/ucCMtmjmB65VzDgGyqKz8=;
	b=cv5HZAqxRrZZcTkeJPaSda7tdVbRy/bpXh0LeqKKylHQEdbMcJRb2S3M5S/QVqTx7yZ1
	 MEbExU/+Hm5BMD+5i+ak6RbFjFXBxhDdwyD8z1A7EtcARTJdFKynbuIqwo14PhBk5A3Co
	 iWa2pIUY2Eq3ciZKsd73YPF8ljQUQPkrVHI9yKldaOk4E7f2tGPPFKOYsnKi5HrJJoxOP
	 aFTnaw3PGuA3TkyjNajPFEA6kSZsOUptxIFIw3yVZIWhbgnAcdz5DdzJbVzTKF9LUQL8x
	 wtgI0QgQhrKyvjzz1sAgtbm4zhN9F/bNX6bGXdn79rB9Y22gQCSEWFwOf5TKS27qGNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CiknQ/tL";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C141606A681
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C141606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CiknQ/tL
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94962d80d34so70570085a.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 06:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827810; x=1797432610; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H/AyoweQssqqZrLvq3Qa7/ucCMtmjmB65VzDgGyqKz8=;
        b=CiknQ/tL0JwwQ9kd+aWvj+Ho3R/mvPTNlgWJcfmFEOpLxpKrdqxJpl8fZjjiz3It18
         C/m44GKWoGJFO/gokTpLWueQBYhdLWuyUAorLTvd8pNuRdSsrJC2fbqG5eLpTEj4i9NQ
         5EZzN5wZluU75R0arQVCaKypcWde8iTCghABk2YxpI/hT7Ir7QdgZvk3IDTBnC6ID+FA
         qmmk9aGOtQeQCVs3lEbGpDJwX3jnluQ3zUawM9HHQmEWzVVEehwOa3KkmTArffWBGZ5b
         cDAlWffluFvQAr1wJXgMJQSgtxIsk9yExruUyYFdsKrzH7nsDADOwqee0STCzkjTDeMc
         AgZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827810; x=1797432610;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H/AyoweQssqqZrLvq3Qa7/ucCMtmjmB65VzDgGyqKz8=;
        b=McAVMo8pgFWALVin1q+ZI1muj7we6ZLQ+CuOAWn6Qs2dVIUS2NHqvJSMjoZpExczG4
         1EtDY1qpU3oKHfdzE4j/AmWda/FIg4wlWRYgcRildgPndjS4fIo90ZpD10fI/OmeUSBc
         o8in8JzW5rDnY1SR2HMRj0gfwQSYwoQpV6kUNsEbO/yZBflIc9qs89Y80GnCcmSAbz8Y
         uDXpXJzRZWt9ywSGkBsUQYWuqJEaAAEd3lw591s/1B9s8e5ZChRn71qUUdtGCgVJZNW2
         VAhZnrfnCoobImUtUtRmo9HmvGUukzN72GXIFg4nxMaHdmP+bXTi7L3qIY8DL5KV+k3n
         09/Q==
X-Gm-Message-State: APuU4Z89jhZJigqX5IkmYZIDMu9AWi0CXZuA1GepzpsMiMG6G+1udWQH
	Ecmj7PvX5HN/oSV1lbwdhcg+2riCtjSi8oJjkQ1XGitvIrJQOXKL6f/N2BtqYg==
X-Gm-Gg: AZFdTZfA6MmwBrJvwSVuCpYxVxkJc42YqLZy1aPSq9l19rrUuIHeeNFtHgSuTwVC0hr
	9tZQYYWi+5MKzDjXBoV8dU1AHipOQ1UDAydsOuY1QF/TMRmP14NFRhV19l0nbzaIplh5wp5VA7o
	uR1edTS0t8DWrs3sT+swb8tC/AY1IEHSNiemLFUsMvB5q0CM9QVoKYDdDNxgOlrDEkNbVN+Pk8j
	2jVEuc6j6ehtH0xPjUK8yqPPPe1zCu/4TdlqHy81Ogw7yF2lkm1IpC+x71Snzku51F12yGTmLgG
	yiBNRmzHF3yHjfDegie3Z2nb78ktPx/kZ9/GREPXSoVE6X9CUZvTe4r0NkkQPxDl92Q9rA6NhrO
	ZtSugWpmbfBm0tOsrKdBZXxsqwVx+sKKL6y9GDMNwqSTNusMd5pR6B0J88DwxuTDqljNHURk9xD
	gJ+KPxL5kLZUZsO9n+LauKzLqyWr6/INLt0pmfRiSnGXL671FlUJn0Cc2hj7/xN7ZAAwsM8zbKT
	zykNvkK1OA7ymcGqed3iUeVTk7D5UFuX1csgTkuWV/RGLPuXnELEpNJBlM6RA==
X-Received: by 2002:a05:620a:4443:b0:93f:2236:a61 with SMTP id af79cd13be357-94ac2f2fd5fmr527301185a.61.1796827810003;
        Wed, 09 Dec 2026 06:50:10 -0800 (PST)
Received: from [172.17.0.2] ([20.109.70.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318e4f5sm19142886d6.41.2026.12.09.06.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:09 -0800 (PST)
Message-ID: <6b196aa1.930e51f3.27273f.e91d@mx.google.com>
Date: Wed, 09 Dec 2026 06:50:09 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2824037467128744759=="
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
In-Reply-To: <20261209125557.602048-2-rolandschober1968@gmail.com>
References: <20261209125557.602048-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2824037467128744759==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237015/

---Test result---

Test Summary:
CheckPatch                    FAIL      8.16 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      2.06 seconds
SubjectPrefix                 PASS      0.72 seconds
BuildKernel                   PASS      30.67 seconds
CheckAllWarning               PASS      34.49 seconds
CheckSparse                   WARNING   37.21 seconds
BuildKernel32                 PASS      30.32 seconds
CheckKernelLLVM               PASS      33.12 seconds
TestRunnerSetup               PASS      716.90 seconds
TestRunner_l2cap-tester       PASS      15.52 seconds
TestRunner_iso-tester         PASS      19.12 seconds
TestRunner_bnep-tester        PASS      3.05 seconds
TestRunner_mgmt-tester        PASS      88.39 seconds
TestRunner_rfcomm-tester      PASS      4.41 seconds
TestRunner_sco-tester         PASS      5.52 seconds
TestRunner_ioctl-tester       PASS      4.61 seconds
TestRunner_mesh-tester        PASS      4.39 seconds
TestRunner_smp-tester         PASS      4.23 seconds
TestRunner_userchan-tester    PASS      3.10 seconds
TestRunner_6lowpan-tester     PASS      4.34 seconds
IncrementalBuild              PASS      93.78 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v7,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#131: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15070803.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,2/6] Bluetooth: hci_sync: Disable PA before power off clears the sets
WARNING: Non-standard signature: Assisted-by:
#159: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#159: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 137 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15070804.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,3/6] Bluetooth: MGMT: End an advertising command for its instance only
WARNING: Non-standard signature: Assisted-by:
#136: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#136: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 48 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15070805.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,4/6] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#225: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#225: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 1097 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15070807.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,5/6] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#142: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#142: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 235 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15070806.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,6/6] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#162: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#162: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 560 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15070808.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1324

---
Regards,
Linux Bluetooth


--===============2824037467128744759==--
