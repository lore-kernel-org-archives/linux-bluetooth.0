Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880437;
	b=tyKYyVbU+G8yyu51J8hvizuuV8gzsP0Ptla6+i6/aTeX21g0D+1aCt2uGnk/+Hi04UPo
	 pPIDYYs1XMpladDok1Tl6uh1ObyYa8M+kqw11WUKuD8zolY2bDANHT7o1zIfPPktiitZx
	 EmWRQqONF4CJf+VSWCdhDLcFgOecK6lrgtagaHRYkzb1oilnZ+xORdE/rp//gv6bmUh19
	 YDSDb6StfwpVHYt3UnNbvZ+yB3FqwKSDdKTIwiWGtWovIV8It/aL5EXl8EWWm8wOWICNm
	 QZkCFOaeFbWtK6sAGsxFWmYiIyilfllKTN8AbAzjdJ0hLDZ1iiZlL0XCdyDlY0Cz3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=slSIH4Oq8nFFCm5rqpZhMAe3x8J8ibfKQU+SMMHR7Pc=;
	b=K1qxnAAHO8aJcqkxkKHPG2lxFNrejLzJZGv0BEAQ9ap3o97FH3oMTe583Lczh+xkKcKj
	 ztxvk+KTWeQZ3AL6HIiX/FtSA4xfGRm6cfEVyLhNLRdB3N+j5yykLkH2IEeugE074KmYx
	 aXtpxqoKuvTmdXCXaAEX62jfcJCddJjIwFEMDeOmSaKfxFpgPG99oJNL5aVLxZSLTcSOI
	 qfrbKS7LqEOIK2lQTVwE5Uw8EBCI+XNxuHzdWhR8e+10xmHXXu5CNCZOkUy+QKJno26Hm
	 6/i9DEG7+bZsi+kNXGVl0nx0GEmqwUEBvuHYgzcfDXxdPvsQT2oa0CgcXIotDLDYeIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STOvW83U;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C01606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 05:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STOvW83U
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5adf7eacdso587391c88.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 21:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880436; x=1797485236; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=slSIH4Oq8nFFCm5rqpZhMAe3x8J8ibfKQU+SMMHR7Pc=;
        b=STOvW83UUUPgGzLkr+j2tQO0hKHStVYONfFdED8pTuKZDzruYXubbk0LVZe0i5inqX
         AEmLhTw/bN1U6arYIYGJRuzHswteWRLy0/WXmoRqNz41OhWAhfvtf4qdnhRaXbj3/eYO
         aEENRkVAeIj/TWfPE0QrQo5YcTN5d3YS/rMctIfGcMc7RTq76Vp/Oo+mGJr4zpFw4CXO
         jQQ6Sh0axyc0heRlEigJITJRWbWdfC5vfKheLDnE9ny25VD4m1eflUMovn1IhBvIf8CB
         4sukHvsQaFHG2tUmg9y3YLeME5OxLu73njSFVDTq7PKMwSQKVTM9XlyftkFWVecqeAsW
         hKcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880436; x=1797485236;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=slSIH4Oq8nFFCm5rqpZhMAe3x8J8ibfKQU+SMMHR7Pc=;
        b=pK5JtM2eFbYELu4o3Bfu3NZit1/lTIG9r07os3znHfQuOUzLK+1QuQPLnI44odqCPA
         njzTZ+ddxMA3xP7rOLDA7FSzwOHBN6zuArLaYDAlIGR7h70HkIdy4y2M3vhDR+J7O25x
         SQWDdDAYyZmoXaK4Jk2HvY/G08/zh7ilXPKueP2va93YmyA33FaaHb2qnTj0rnX30uaF
         2es1CHAnF8WAnil066xnClp6r3GUPwpxg17g1mKeKfb5XR9OyALq8FH0hPP4v5eb9POh
         Inp5uizsR22Fowl0/m5XF/U3ETXOiNZXpX4ReEKcs4C9/dZkGCzvU8OR1NvRksVlyJZ4
         GPlw==
X-Gm-Message-State: APuU4Z9lEcY/Q6DKbP+rLeHQizTrkhkykKsoM3BJhMQs06iDIouZB/RU
	FBE8HTdX/8ie/BVufgkPU/RaAsZKx/m9ZabcKeWA/lgmc8lIPr4Q51Wqug792A==
X-Gm-Gg: AZFdTZczOO1qkjSsq2gfxOPGQ07wIZroYWT2s+sw0yf70gE6fn18mvd6vwO+J4glSsA
	M4p95h+IwKafIdNQrW5qU+RlWZS5JhLVKdSPXjbVRx8PUPy6kQzoKnNYc3YPGRXgg11vN79ag4P
	RLQHSR066D/sAk5jx4/9ECIEbG31Fd+PQdnyHB031zqCQF6vxRUfObon/OQx7QpZ1L9M/fQcCT1
	fkr60iHX8CanGtIo2KVEBNM/tJRmgACV56RAtGAN2yskwglrNS4PtYx6vtzJ2QVNAEg7/hQgAUu
	OjVUAwrpo7NZujUtSJ+KV+7t7LCmoll5ZN67ZolxrYre8mqW+Om5AKEVB/urqLd+xjNMHALK58G
	CM1QY7GqXlrL30CVQNWpmCXeo0oB1Hf2JxlQGAb5fR96LsL6MvXPwHJgN3gecjZvTzqCBfpimZN
	0HkX5k23F3SnRBc3i/FsO6qr8Yf0LnuARvr4+Pqn0DBN8T//8wzs779BWi0B2cAGH4cx/nFUVSN
	BuJ2HdcBUdVHHhefnpygQoIgMi4N6HLKvHsPdgLK5hhOc+sCcXXJhvoO3lXHos=
X-Received: by 2002:a05:7023:883:b0:1b5:9b36:eb04 with SMTP id a92af1059eb24-1b5fe898e97mr5295624c88.41.1796880436206;
        Wed, 09 Dec 2026 21:27:16 -0800 (PST)
Received: from [172.17.0.2] ([20.171.198.146])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm13149715c88.4.2026.12.09.21.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:27:15 -0800 (PST)
Message-ID: <6b1a3833.a99d0424.28fb79.1eb9@mx.google.com>
Date: Wed, 09 Dec 2026 21:27:15 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4220489265773799201=="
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
In-Reply-To: <20261209203352.199162-2-rolandschober1968@gmail.com>
References: <20261209203352.199162-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4220489265773799201==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237496/

---Test result---

Test Summary:
CheckPatch                    FAIL      4.76 seconds
VerifyFixes                   PASS      0.17 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      1.11 seconds
SubjectPrefix                 PASS      0.36 seconds
BuildKernel                   PASS      20.27 seconds
CheckAllWarning               PASS      22.54 seconds
CheckSparse                   WARNING   24.31 seconds
BuildKernel32                 PASS      19.52 seconds
CheckKernelLLVM               PASS      21.48 seconds
TestRunnerSetup               PASS      467.25 seconds
TestRunner_l2cap-tester       PASS      15.01 seconds
TestRunner_iso-tester         PASS      10.37 seconds
TestRunner_bnep-tester        PASS      2.77 seconds
TestRunner_mgmt-tester        PASS      82.38 seconds
TestRunner_rfcomm-tester      PASS      4.09 seconds
TestRunner_sco-tester         PASS      4.95 seconds
TestRunner_ioctl-tester       PASS      4.11 seconds
TestRunner_mesh-tester        PASS      4.08 seconds
TestRunner_smp-tester         PASS      3.87 seconds
TestRunner_userchan-tester    PASS      2.80 seconds
TestRunner_6lowpan-tester     PASS      3.94 seconds
IncrementalBuild              PASS      58.90 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v10,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#133: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072591.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v10,2/5] Bluetooth: MGMT: End an advertising command for its instance only
WARNING: Non-standard signature: Assisted-by:
#138: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#138: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 48 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072592.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v10,3/5] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#228: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#228: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 1015 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072594.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v10,4/5] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#144: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#144: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 232 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072593.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v10,5/5] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#163: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#163: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 558 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15072595.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RFC,v10,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions

1: T1 Title exceeds max length (81>80): "[RFC,v10,1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1328

---
Regards,
Linux Bluetooth


--===============4220489265773799201==--
