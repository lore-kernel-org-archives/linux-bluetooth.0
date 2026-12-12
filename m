Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049469;
	b=I84xCPcF2oFW0enJWvA2QGbe/8DgNgjqMTaxigO4oZq7bBxvsBw8aUytb07QBktCgkJG
	 r/xQBGah8/YhOqvnvtLFp3Q5iRFOUVPpX/vPd0c92L+T9RH4k7YSX+SJSGHGPrjCaLUrd
	 U1zJU0oipdLbDmrogRWWxOkHlp1tWvcwnT59dte3kaS2tsrGBUvNpyMFbX1Cvl3i+0yoi
	 z/41ooSnAObEB+cA0F4WaU4r3ws//0TiIYe+otmB97IgFLFi1KGm76gRsnswaC4rg/sVb
	 TiOtAPYb+YnYrJVpFU5F1IjDOxwwAyU9aA3rfLGFsYnUR11LqPZJXkh9Wmh/xXZBObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=uuBu1skYqKeQkeRmYmzy8E0lZPOAjlN2hhL+GlJwTaY=;
	b=PoVU+tWd31J8NqRIzD4PI0gkDQO0DXfvFn3pAIQqPKM7IJ2PQXsKeB+OKcAedA9vnRfp
	 OyBEbihUnLyE2gIr70O6MFIZzDSqPeCOX693k6ayd4tdOe1cIL2CCAlU4eAO2wMAzgk0D
	 4Bj9QIFYOh/eDx9zPRWBJTsK1z2/fthOPb9AYMjR6tNqSyX2juy03ohUJhlg+sDBtscub
	 BLpkNcZqzxsDXOox9vSQ2up0OQMU3CCojemXrI2nT41MeHM++6VIhPA/xn4dSgB0KMUjg
	 CE5Zpp3EYYaCGBWbhf4+BaTvahckhtDipbvfLeeowZAeq0CJkq0IkpJFHbe1Sopy7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iri0ZaNy;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484C1606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iri0ZaNy
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3341194c88.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049468; x=1797654268; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uuBu1skYqKeQkeRmYmzy8E0lZPOAjlN2hhL+GlJwTaY=;
        b=iri0ZaNyqtxIdW8thXVEwtDskZvfmjK/qtlYNUIXELmGr6FmjNZbJLhwyZRQML2FPq
         sO6e9nc6xhVwRD5xHeOneOdusjs//U5I5ArtFipFuhZhMBGCVE57yEmptN8PZnnLvCER
         UcJcIHWK+By8RnH0FswiFL3ICcYKS7lAsujlsrk8fHEoqPiYtdg6hoLna9XSaXWZc4hg
         xyZgcjpwrS9ljlSr4uKOWASWLwj+bUgWM6+PM0T06LemnUTTqgqZgOjDdZDDODZ4jO2F
         Dzr3ys5vz3/fAKaQiydo41dPYPO+rZDTN2VpaTvZB5vmz7LlF/6z2qxiSWvyoBaswKzg
         SNeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049468; x=1797654268;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uuBu1skYqKeQkeRmYmzy8E0lZPOAjlN2hhL+GlJwTaY=;
        b=FS33roHng3g931ll4tm990EeYvadq7NkOS3febUJB73O7/OmI+s0X3VdgK+YJlkV5c
         trsAsxxW9kwMoq0rbh5yFog3a261OJd/QLgpmPrYB1kQJHwdoF0iewmnQrxO3GtMMYYc
         kFbOWYpVkIjnTbcJrVl+zgZXwGtSV8KkSvtWbRlGCnxQhOap9tNoxu8EF0NchWwjr1pv
         O+3VIuUkqEnaLWLdkFxwWztucDUzU6/p2e/Ly4FsYaixyWx4FkumjdCZc88U8qUhuj3H
         UTKz9JxNffiBmFGnhSmcw7SviuEXOFReNEbW2bEBNYsBU/RCPnM2jYfrLXWaOXohkOGV
         fU2g==
X-Gm-Message-State: AB4q+uG/oGpcJHPmFcq1qkhvZk6WSehcljHqGOiuFt7kW/K/QWTojAvj
	Htmz2yUDdmyzgTrfoGfCNFcOBk718iRDzaJ9mpoSvGkinVWrJM89AEXgZMxcFhBF
X-Gm-Gg: AZFdTZf4AtfX+jIxhFt1kIszwxP/za2xzJhfgAOjh9XK67cDjpfbdMGgzztthpTbjAb
	QAchGY8mvi18IRapSpM8CYNyJEc/HLI5Slj4KNfzhYW7uu3XuNbB3F+OrURxZny7MYms0Jt2tog
	QnQiMLPBWwmyjJpxH0cyuc/GU1dlR1QibwCNVplIhL5F07Lq/6RKZfSKC7qnOUgC65RPdfD4DFF
	hNp/89X0lIv0TobUDoqGnZHHbQ5k3+IiGGoCqm4uuFkCBm01U0pJjJYzvU7em0R5iXwYEq8BFxw
	4c4YzMwUIJF9pHIamo0ZSZc3o1APgRyIVojmkpQC+kGZNDBac99KHIqFwJl/0iYRRcmHolkTMvM
	yfLRwRG0BNu0s470aHHUMaiGy7goCBAsN9bsPnIYJQMib34ob4odJGeTX8Xu0i1Jvi3pjZHOU/r
	CWYtXG9/9ZzfQJ2xeqb0bRO5e//7+Xr5WB9E0noMyIkvKQYvD/Gyv02ckmmPYLIkha6JPsQYv9u
	QM2JCC8w1qUPtiTnMTgJVtPbLAIEHp8B8kEAjOsIKYLUfLr7QF3ayRxy8teDtaBKg==
X-Received: by 2002:a05:7300:e60d:b0:389:ade8:b005 with SMTP id 5a478bee46e88-389f6313adcmr947198eec.9.1797049468161;
        Fri, 11 Dec 2026 20:24:28 -0800 (PST)
Received: from [172.17.0.2] ([172.184.209.148])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2064185c88.15.2026.12.11.20.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:24:27 -0800 (PST)
Message-ID: <6b1ccc7b.8af4976c.199e6e.6929@mx.google.com>
Date: Fri, 11 Dec 2026 20:24:27 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7976241477317332547=="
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
Subject: RE: Bluetooth: Fix discoverable timeout and broadcast sink QoS
In-Reply-To: <20261211190413.7250-2-luiz.dentz@gmail.com>
References: <20261211190413.7250-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7976241477317332547==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240354/

---Test result---

Test Summary:
CheckPatch                    FAIL      2.23 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      0.63 seconds
SubjectPrefix                 PASS      0.18 seconds
BuildKernel                   PASS      31.04 seconds
CheckAllWarning               PASS      34.85 seconds
CheckSparse                   WARNING   37.51 seconds
BuildKernel32                 PASS      30.81 seconds
CheckKernelLLVM               PASS      34.73 seconds
TestRunnerSetup               PASS      748.54 seconds
TestRunner_l2cap-tester       PASS      15.40 seconds
TestRunner_iso-tester         PASS      13.07 seconds
TestRunner_bnep-tester        PASS      3.13 seconds
TestRunner_mgmt-tester        PASS      89.06 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.66 seconds
TestRunner_ioctl-tester       PASS      4.65 seconds
TestRunner_mesh-tester        PASS      4.50 seconds
TestRunner_smp-tester         PASS      4.36 seconds
TestRunner_userchan-tester    PASS      3.19 seconds
TestRunner_6lowpan-tester     PASS      4.44 seconds
IncrementalBuild              PASS      50.30 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v9,1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#131: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 19 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15081534.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v9,2/3] Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
WARNING: Non-standard signature: Assisted-by:
#132: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#132: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 16 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15081535.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v9,3/3] Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
WARNING: Non-standard signature: Assisted-by:
#140: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#140: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 191 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15081536.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1352

---
Regards,
Linux Bluetooth


--===============7976241477317332547==--
