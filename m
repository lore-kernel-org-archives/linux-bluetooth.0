Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569429;
	b=k4WDFBX/CJ67z5YliXj4d7D+WduU33XK50EvUp9JdOeA/zQZK3KLwmUhoIIMx83HAgef
	 bePEnUCCeVmke8dNYrreo2Bn6IKjSQyp3dmT8D06XXerO19B0K0iIFi+qy74sG/NYM+ph
	 wPqph+Aag65JGBdpFZ82JrTkMVnVXsIWGdA8bpm28qGbNk8Te4fAJ7ekQtXjMjGPciK0g
	 sYnFmWC2rqt6uKX1YDgCD09vML0KTv4zQ061jweSaiLFgLoIHJwIleITDmke+U5G+QhWK
	 M+3niUjFzBhPq9lQMZiRx+lEs9MlhYKQ+vPFEkBhXHeKsuM5TUSJhtJbSMl5CJvY66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ge372tSAMbUMojIarqC1M7cvybnx5Nxg8k4wbMYia3g=;
	b=ByC2PExc+BK/HT9HH8SLnRzjNVHHpSGwMq2uX7fW6Or+OYTytj6OCWaHbEETUfZwu1ki
	 Miz4kiP4TxWz6tA0i9aXhllxbxHEAA8M/tqgp6xYoysS6odRDotMBXMcugohKEvh/XJmf
	 CngOm1ASkVyO8gkEWY27ZVz8FoBFkcPZkjF2kUOSVwjn+XXtjTwVdFzKhQGfZwEwlcyfR
	 h85jfQ1tBQyROFZzinKBBGsFI9gCErQwpOSDXockWmyiSv8kg5t5PoyvB6vHl8aaNXfR0
	 p/PSz25cmWwfdX+eycbdcH8VYU4wHcJaLBShDDzEVI2byz+aniVTWON6nXq7xuaqa3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlZiu5Xb;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F83606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 18:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlZiu5Xb
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5624511ebc5so20613671cf.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569428; x=1799174228; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ge372tSAMbUMojIarqC1M7cvybnx5Nxg8k4wbMYia3g=;
        b=qlZiu5XbzBX7k+gDkmmjy4nuPlSkGMTbzMvPBjRne3p515S+9IyCGCN8RnBscX+nDN
         HGEDKl20pP7TpUUa5rj4NnLsma7ZsQkQgOb/b0ywwqm1qJtrIFe8sZTSnQhfj+E1U4gB
         3F5iodkC73JjEQ0czRWBipvvQ1ASaNfhXHDM8AZEeq5WB6qdDNxYzJ3EsypahRPB6aSu
         kkD0zcV6OaDdShML7FmARCTAZQAQcv5wXkmkaiGo7/7ZMscjB+zAYgrti/Ak+SLnwpWa
         gRoWS5qlTca39X//pkPuB20YgjTFO+6qSaQDPG0Uq4jKFEW17aMFOCvo0p6881QAYH3l
         1oIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569428; x=1799174228;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ge372tSAMbUMojIarqC1M7cvybnx5Nxg8k4wbMYia3g=;
        b=zUL/K2w+gNGVAqif6Iz64BOrwl5mTKGRZ313VW/k+NKhi6Au0BVMtcVqSXSGqo2Vlu
         uRXkuvgygHmfQC+3M3+cFbjnQNnVT+gQYa0KZCSeomq6ZojezG0nUCHxnnbRTS1VQ6c3
         CZ8xfJoFRPsXTyo1FniysKvkWcchsyVaHs29FzhzNOpNCrmf+4dgsSc/F6Sd0XrB0uoc
         b5mCFlx8BQmgvUCvMzLAnKtk53smdB5PlE5CWgGyuvwwWWsJbWkP+hTS0i3VnBnHeZc5
         4TnXE4MMPoSnx5pfPCSewlvuzXooe4I9MuPPdvOrlvMR3xcYimSzBW5yPc+Y3D6uBZvr
         0qFQ==
X-Gm-Message-State: AB4q+uH+KYnpz0sKfZYG1hhcffUyCv75NTXao2yveKCPQ8D6BOTIyAwa
	MvQGnMMXNDS/yUiOWCmhtO8Bl65o/wsRxtRREwow8jnUaFqW+UY6wixrXy/3EQ==
X-Gm-Gg: AZFdTZeyuHGs3zi7XwQCb7+1Uk9DiLH+gdlN7Yeus18JvI29SNtsC0QTJw7I2bxyghX
	rRvkbwUvuMiWdZcI6Jz/gBtT8sDotCuSe9DQl8y9veqRWkE/eBZFGFuYv5oly/dtxaK1wVbScgD
	6u+qDYZtVV+EnvPP0HJ+OvIaJVlqc3VjQLw0T7D3ZRbuU5kQyICpXDmZQLXjGlLahzZGFJ5KHeF
	wSDDbJ8o01OWjBZZpGc1lXB6hUf8q3gCLiCx2EerWV1PlSAnUNZEpsM4+orU5EFW2Q9/1c7E2id
	NovRrar7/jhDSdqi9YXYVHFr10UMU5VpneAt8MEasYNA1WcoA35zevLqmny4MwwBVQo9vnmsHdy
	i5Cx3Aq1SaFxYOngErKD25MQY5Jp7Fyo02x7r5j5wSNnEit0cRRD2YXmGSlEL/9EW6qgrvkD3Q0
	wTergHIkhSMcg5PHTAJ30+9S6jJ6+kDEf2lN9sBjLGr1yEZhHeFtHQ4MRvxoA8K2WQTEe9YUZhW
	jxq7Zg4uFslTuPn7N5O9AP/vXcL+73/HmERdBNPd3W/oYVLwGiqLFwfcfz4O2Fu2eewJdLk8K1k
	651Fxzq4
X-Received: by 2002:a05:6214:19cb:b0:924:954b:a0a8 with SMTP id 6a1803df08f44-9249fd058f8mr440807656d6.47.1798569427665;
        Tue, 29 Dec 2026 10:37:07 -0800 (PST)
Received: from [172.17.0.2] ([48.217.76.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm188458096d6.31.2026.12.29.10.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:37:07 -0800 (PST)
Message-ID: <6b33fdd3.7a47904c.2e50e9.734a@mx.google.com>
Date: Tue, 29 Dec 2026 10:37:07 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8595047898358168232=="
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
In-Reply-To: <20261229103112.1236630-2-rolandschober1968@gmail.com>
References: <20261229103112.1236630-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8595047898358168232==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256036/

---Test result---

Test Summary:
CheckPatch                    FAIL      9.61 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      1.97 seconds
SubjectPrefix                 PASS      0.75 seconds
BuildKernel                   PASS      25.69 seconds
CheckAllWarning               PASS      29.15 seconds
CheckSparse                   WARNING   31.32 seconds
BuildKernel32                 PASS      25.40 seconds
CheckKernelLLVM               PASS      25.71 seconds
TestRunnerSetup               PASS      592.58 seconds
TestRunner_l2cap-tester       PASS      16.60 seconds
TestRunner_iso-tester         PASS      12.23 seconds
TestRunner_bnep-tester        PASS      3.02 seconds
TestRunner_mgmt-tester        FAIL      86.38 seconds
TestRunner_rfcomm-tester      PASS      4.35 seconds
TestRunner_sco-tester         PASS      5.36 seconds
TestRunner_ioctl-tester       PASS      4.41 seconds
TestRunner_mesh-tester        PASS      4.33 seconds
TestRunner_smp-tester         PASS      4.19 seconds
TestRunner_userchan-tester    PASS      3.07 seconds
TestRunner_6lowpan-tester     PASS      4.26 seconds
IncrementalBuild              PASS      93.44 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v7,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132459.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,2/6] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#200: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#200: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#341: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 1357 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132460.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,3/6] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#158: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#158: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 359 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132461.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#141: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#141: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 178 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132462.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,5/6] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#175: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#175: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 507 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132463.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v7,6/6] Bluetooth: MGMT: Add the PA socket experimental feature
WARNING: Non-standard signature: Assisted-by:
#128: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#128: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 103 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15132464.patch has style problems, please review.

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
Read Exp Feature - Success                           Failed       0.017 seconds
Read Exp Feature - Success (Index None)              Failed       0.016 seconds


https://github.com/bluez/bluetooth-next/pull/1470

---
Regards,
Linux Bluetooth


--===============8595047898358168232==--
