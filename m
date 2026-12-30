Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630225;
	b=JAmNbV9ji/0joJTojdiL5XA/f0Pp6tVi0Cm0MyIBXXYGY3dhKv9xnPIu4MczcushaXDd
	 TlaMksh/zxciNr8RFyhOvQOj6F+kYthdpUuVTywYNGlZx8IcE31kosOGm9FPnONjd7fWv
	 XpugS1N3KTjYK+BRi75GTYd1xOJLOT3QK/Tb/vb8868qvTmXtZpSxK9MHbT1/n6+RboS4
	 TSY4AFsEm3xJUWwc8GkD4hzeicNCW1vQhXvbOREc0XjaTaCTSMR2iqQZTIgXiVmvcIhaw
	 eF8WUt9ZpfzXxXCoW6ZcV6e6vVpsJ960Qq2oGiZWa9M6QPmEV6M+UT2k7mUSVALINJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=T/WP5zdVhjpui/T2Y7gv9xYZ+aHdxFmRq4mePYzQTMs=;
	b=yMqzoexdMj6r4QHeUgrid+y6ZVjs3nlzrDAavlgCVrIc+dH9CLBY6DFoJ/IoAgNDa71v
	 +M1FtkO+nljRwkWgU84F1eXCRNHbcx3fr3bCl2UckYfMQVlud+SOQr5oarynFcX6/e9MK
	 XOtKagCRarySDPDI5uXIfYRn8H3vSX4ji5oexrI0TAM+WSogP1+GFBKhwX8IPm8Tm8+Yw
	 LL2sxH6bBQF8FaJNKmewwkHyyPdTx7HysLPAjgCpnYpauB0n7w3+zo2H0fwaQAdqZ2AKd
	 gSzr6QLbA3SnPy92grTdY3rmFPYD8SHMvtgbCF0yx4mvooFhqlarktmaEI5gBlCod4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YArkVHZW;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2010606A683
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 11:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2010606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YArkVHZW
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11919729eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 03:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630224; x=1799235024; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T/WP5zdVhjpui/T2Y7gv9xYZ+aHdxFmRq4mePYzQTMs=;
        b=YArkVHZW4nfD4V5Q4PX4RFCvfRJSDuxc6LPQq2ne7dMokHMepaVjhUWYWStgprMvNZ
         39IfWJ8tJDJn6moXbquZ0HfHimshgjifV+sDRilpArl7bBxORxOch6bNkf0VA7lXxnCR
         +mMBGtpQeyCTjx4Q69MJOoevHuoqwWw1UtoKjZ2iUIjKGzU4Y7GclOsb3/Zl8C0vIqkA
         l7aROnWVdkUNhyF0dP1UdnL1Qg5M5FhTVKh92vjzzPAs1g9I376unELqAvXyAX85JKvn
         giHhE1eYVQcviVlfnz08a5JTGsbImQERaHZZvSCOQOdqI+QS1rBy5EztUfHzcSD7pmeQ
         xh5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630224; x=1799235024;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T/WP5zdVhjpui/T2Y7gv9xYZ+aHdxFmRq4mePYzQTMs=;
        b=Ib3lbpvf8U0AeVoz9ALFSNQRgHqPdqEHmxZT00sDeZFim3G7eO1x6rf4LhkX4+l9g1
         9D5zJPImrqfyCMjCN+lupWiK77zZ1Q2hoAJnzJ4NJfaEs4YWI5r0VgjEfgrxRDihx0at
         i9Jd8ghb6swA+KkG9/ikMh3etQLpBKtPF4g0X3neUUb/g97253R09FK0jrOTysuHhC+W
         JP8qGeCeYyylpxd0LzX9HwwFqpsUfAfmfyCcsVdEEL8Pjjwta9VpjRE25weUXPLg36fH
         ssYEFCZEwl8LUtPRLK+A4lpVdo3HzacwJV6iDUEToE9Q0dGZdauKL0M4vLNTKsO+uIye
         C7+A==
X-Gm-Message-State: AB4q+uEy773rWYoxr32FjphEPqvrFqR3NH6XbTxndsdfV2ObXDYeI1mr
	oYKFVl/IEFHY3jnCH2p0+qdsLajaDG43XExpHy8SjdmUdtS+5YvMoGlkY/ZRLQ==
X-Gm-Gg: AZFdTZfptXey1Cy1/1zWc3oTWrDr73zYR3SsW0GsfOFhsz8gQMR/EnAZbmoh6ST5Qdg
	Nzg5733Y0XMvlbKyYdZNriFe9Npjs7Z/hKA/OD4mrsFxpQIrp3SmxuQc0bQiuEfP+pYu3CB5MJW
	VFVxsME05xDcIWPSM7C4hEje6xQdBYPGqBmus67ZAR0oz670NuoAvH8z28VldK3F9qxObfvUlf+
	21KsIh6Ggz4iA6SAviUkUsGUvnLa30MuAS/kg4Yt13kQrSXyb/9vI83mKjWLocjO/D6e1+wjE4d
	JJ7qNXMcpe/LCQSGEbrtNGjJ9gVcSMamsK7dg8f40Oq2A7sjr8pgJqJlQyZfm/FPtEQCpAJktK9
	3NQBoTkW2sHoOqfmEExru8lyCfinD4AM7hxoxtFvbiO5bYzGSZC7mTp0UqdmXFp7J8SWP1QLtfQ
	fOoAdUdaX6BHXVAzqvLGwoMDFD+4J3L6yuOSdjZe8cV0tgD9AkJ+ozPak82oePL7FcCclyvR/9H
	R/UinPio2KiO2gg9cscYJGPW0v+PcEnqAbKL92oqEsZw89gVwhtwouUdZEhKUWx6Y7iE9Kwayuq
	sIg+zN4=
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id 5a478bee46e88-38d1dbcad07mr18880243eec.16.1798630223552;
        Wed, 30 Dec 2026 03:30:23 -0800 (PST)
Received: from [172.17.0.2] ([40.75.165.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm60525381eec.22.2026.12.30.03.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:30:23 -0800 (PST)
Message-ID: <6b34eb4f.353e7a26.54a44.bf6b@mx.google.com>
Date: Wed, 30 Dec 2026 03:30:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8784371420727807220=="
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
In-Reply-To: <20261230085422.1462650-2-rolandschober1968@gmail.com>
References: <20261230085422.1462650-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8784371420727807220==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256845/

---Test result---

Test Summary:
CheckPatch                    FAIL      8.54 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      1.49 seconds
SubjectPrefix                 PASS      0.42 seconds
BuildKernel                   PASS      23.72 seconds
CheckAllWarning               PASS      26.50 seconds
CheckSparse                   WARNING   29.10 seconds
BuildKernel32                 PASS      23.54 seconds
CheckKernelLLVM               PASS      26.05 seconds
TestRunnerSetup               PASS      552.06 seconds
TestRunner_l2cap-tester       PASS      15.71 seconds
TestRunner_iso-tester         PASS      11.47 seconds
TestRunner_bnep-tester        PASS      2.85 seconds
TestRunner_mgmt-tester        FAIL      84.72 seconds
TestRunner_rfcomm-tester      PASS      4.11 seconds
TestRunner_sco-tester         PASS      5.16 seconds
TestRunner_ioctl-tester       PASS      4.22 seconds
TestRunner_mesh-tester        PASS      4.20 seconds
TestRunner_smp-tester         PASS      3.99 seconds
TestRunner_userchan-tester    PASS      3.03 seconds
TestRunner_6lowpan-tester     PASS      4.03 seconds
IncrementalBuild              PASS      85.25 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v9,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15135415.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v9,2/6] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#200: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#200: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#341: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 1363 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15135417.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v9,3/6] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#162: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#162: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 377 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15135416.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v9,4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#141: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#141: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 178 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15135418.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v9,5/6] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#175: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#175: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 507 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15135420.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v9,6/6] Bluetooth: MGMT: Add the PA socket experimental feature
WARNING: Non-standard signature: Assisted-by:
#128: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#128: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 103 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15135419.patch has style problems, please review.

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
Read Exp Feature - Success (Index None)              Failed       0.014 seconds


https://github.com/bluez/bluetooth-next/pull/1475

---
Regards,
Linux Bluetooth


--===============8784371420727807220==--
