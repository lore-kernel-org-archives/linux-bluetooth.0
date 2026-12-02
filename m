Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180898;
	b=RPf+v9TUDHdlBw/Lfh9STqpHBl46z8/VTjbDm9MWmsLNNI526Fm8Jeqkk+JaQDfDpbM/
	 3U/gpCvHzNXeQ35kMT7w4yf1T980Vrvn3HJuL7wZiBU5iU9NQo4Z8w6D3nx4WxQw9L4/7
	 T5G4l0OtjInmYGAwRUHpJfTYyF+Mqkin2P+rdYwRh8lpwEmF3GOtYKGNjAcs1X9wmJFz2
	 hv+l9EMFTTwgyBCLogT0rQ0uTQaRPfq6ZDxZOHvQdqmcD9+4JEtIS3FgCHpGTnHYPkBRS
	 qBS48c8yOuQ81soZJXa+kUxC4mXXj+p+8VeQYs8QytbsROp30UKqP/ntprKO+U95/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=bR0+pxlGcNtrIHPTp+ciTY7MMjvmZmGG1DdktQml3gM=;
	b=XgXaf8wZoUhbYVvf77sw1P7D5b5mU8rtpB90VcUh/8h21p5UuzBHQy8rK/6Nh+VTpAFg
	 /SW4SoWA9dtyshQwOZkMLpY23lk+zuXUGb/KRfPM2qRjPqXvmbOcJvA24l4MdjmTyJxvN
	 gq1tKptwV0wT5QbQI9liC7Jo6vvC2EIAA0W527UmM1Uvef4rLEhGCiGLkSssVWZB6yIBb
	 bqrPF8ULVyvAiIeiOO+J2gzH9F3abMIRRLQ4zHW0iRPV8+Vs7VObe1rLaledngREaGGzU
	 RZv/L2DNWWxFLjWpjL2hd9JNgJcj7uHKMDy8Yw76cqnHn/SKFeHNxJ/425NRsBet2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsBQxCTe;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B147606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 03:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B147606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsBQxCTe
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so19304368c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 19:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180897; x=1796785697; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bR0+pxlGcNtrIHPTp+ciTY7MMjvmZmGG1DdktQml3gM=;
        b=nsBQxCTemURPD0MaS5OObu1q188QLeHZFRdUPcmos9MLzd1/+Xy8t6uNnyR8eFi1G8
         nCY08INLQyfiyCqls71ODGvrDkALRoFTh4mAoY4T2XLKl4R85LKGvpo2FKSaKmQlLUWY
         k8mxngoEol4acCY0PKKCYQA1PHyf0vHvtvZ8vvZVZJwpA3QHDDlD2n2/5XZ71zKIfelJ
         Wmp9jXJb8zU+9eMgIuTK4TPykPYkmhYFgef5XXP+/VqMkoltiHs+pUyvg8X7CDszQxR3
         a3eS6hhmH68ZRgiwsCOL/5BkM8Y80mlQ3UCmutk/OQfFpvfdPfLEDDceQ1v5Rdf5g3ZC
         HwCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180897; x=1796785697;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bR0+pxlGcNtrIHPTp+ciTY7MMjvmZmGG1DdktQml3gM=;
        b=Z1HMtOTLCQoNO6KGsOor2sWgU7t10Sk3YEgGUD6Q7B26VGhkqj+wqswWFugc0qDMPB
         IWwlXAPFVCh8j5UfXNYpvMJ06llDnU0Jq32Pu9ooZNerCPWCaQhYOUy0mvEaLLVp1JVL
         2TFhJAJn/fJxyiv1tDLMjdgEKzq5xGmcJ7vMEebuwGHh25RFsxbLu3edsgk1/4BeguG+
         qFdvuOIqvNA3+HZMYiONZuysPUZJK3k2WhsJh7vINc78TFw+WZBP8QCnXHmOSCWWShlt
         W1LRMYRZX1319Z13Pvcr3mXyzxfZ72RD8EKzkYaDhuePBEs4LPr92yghILlesOpJAG5q
         edyw==
X-Gm-Message-State: APuU4Z+vQcLe8fOkrj4jzqCmPAV3Al8A3PudwsbfQBEVeB/JmNYE0HJ6
	+XIumltln1jvy16GgCguMtpmZxhe39t1I5IVpOuEiUzme7xTjdmhtcnfpUohMg==
X-Gm-Gg: AZFdTZeATY2f85PXk+JWexN5jSG1L3dqKgtcI5baCXBrFSPDJ2IqyeclbMS8Z1+xpZZ
	k0clEN8UchpIqqT8RBPrkMdXna145y0L3IuWIrdQCRSYvq+arKzOH5tkGxp+oWgu3wmCPgpPXEV
	11nS/vxczQmZAd7bWu9GL8p13TLjZ3bPJ9fT7C9pCyHbzZ2oM/ScLZ9JwlDzTqVfpWQrbF6WYWJ
	cPJEnLUwNvn5G78Du6f/K0vzL9TY2PUPl6YVwjymqUitvAJvFXZGDF4D+r5GssyElHc+sh/xV2r
	wERS+TeO6nKkQk35bAdFKChqFckND3bsleXdQkBdhz7gbVx1q84HWIDTD8/dPUH28GVKeiAPulr
	d8G4nmAKwxyMlpEuUSELE2HHFvn+cRO3YDfj1IdnqTnzxORmVFzQfkKh7QtNTWPS58qONKeZPsa
	TKZcMHSjy9R+bjaxII8R1hamS/Aok198Ru6NUphWQ6huBRyR0zmd64UaZWJg6edDt2toz/GGGVY
	P6BSy9EMnOcGAEwHAHPGPEthVzBZbLfJrdxwdTDNqboofoLFryOsPzQG/BrFRQ=
X-Received: by 2002:a05:7023:a8b:b0:144:e535:3ef6 with SMTP id a92af1059eb24-1b5568ef837mr39789208c88.41.1796180897016;
        Tue, 01 Dec 2026 19:08:17 -0800 (PST)
Received: from [172.17.0.2] ([20.171.125.210])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm85792008c88.4.2026.12.01.19.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:08:16 -0800 (PST)
Message-ID: <6b0f8ba0.a99d0424.24609b.74d3@mx.google.com>
Date: Tue, 01 Dec 2026 19:08:16 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0547072526756492022=="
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
To: linux-bluetooth@vger.kernel.org, info@jwillmer.de
Subject: RE: [v2] Bluetooth: hci_sysfs: Wait for setup to finish before system sleep
In-Reply-To: <VE1PR08MB5247CF05F85E7D0016A29353D54D2@VE1PR08MB5247.eurprd08.prod.outlook.com>
References: <VE1PR08MB5247CF05F85E7D0016A29353D54D2@VE1PR08MB5247.eurprd08.prod.outlook.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0547072526756492022==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227920/

---Test result---

Test Summary:
CheckPatch                    PASS      0.92 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.07 seconds
BuildKernel                   PASS      31.53 seconds
CheckAllWarning               PASS      35.27 seconds
CheckSparse                   PASS      38.04 seconds
BuildKernel32                 PASS      31.05 seconds
CheckKernelLLVM               PASS      32.39 seconds
TestRunnerSetup               PASS      751.93 seconds
TestRunner_l2cap-tester       FAIL      14.96 seconds
TestRunner_iso-tester         PASS      13.43 seconds
TestRunner_bnep-tester        PASS      3.14 seconds
TestRunner_mgmt-tester        PASS      89.46 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.62 seconds
TestRunner_ioctl-tester       PASS      4.67 seconds
TestRunner_mesh-tester        PASS      4.51 seconds
TestRunner_smp-tester         PASS      4.38 seconds
TestRunner_userchan-tester    PASS      3.21 seconds
TestRunner_6lowpan-tester     PASS      4.45 seconds
IncrementalBuild              PASS      29.56 seconds

Details
##############################
Test: TestRunner_l2cap-tester - FAIL
Desc: Run l2cap-tester with test-runner
Output:
Total: 144, Passed: 143 (99.3%), Failed: 1, Not Run: 0

Failed Test Cases
L2CAP BR/EDR Client SSP - Success 2                  Failed       0.026 seconds


https://github.com/bluez/bluetooth-next/pull/1269

---
Regards,
Linux Bluetooth


--===============0547072526756492022==--
