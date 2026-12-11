Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987748;
	b=hRzd8/7DRTnLEzLDkgsNQ69xmAzhLALdtf5Qzs/wta7WCm3sYV/TrJ34JCcIFROAo8AA
	 nvZ15ZcxubOY9PtbHzO2pynw39fsBWENo3icjjIwFDL3nqAhsFbO1+Gvr4x8EwUQdNl9k
	 6sSoknmVjIAUYyz534eAXalHFWLVhwFtmwYPo+Z5cmZBmwNgp1Lw63pRpJ1ylpoEVD2gC
	 h3GMwJwP9mGF9HVxuV9JNsr8eiHMEGFGiy2Xh+TktYDO4bi3jln5+tfJo0X6BJnrYJEoK
	 P4J7lqzdpBulC/QO5clC83Usb89vhvKGBncb/zKncw/k/VC7sGFwhMOm1h4tdHlM1wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=hCcIOcZyWPgVaQg2W8yxm5xraDv+BsOnx6s3H4rVZoE=;
	b=DA7HiKEaLSpmOUkb88TWhMVC5y4IvDqSro+7visXfHsSr2QH7Tmp5d/tFRbXlw6hctpO
	 0sfjysNijWZjHaXyq+m4J4v+jtDliq7itPEJImGNbjFI+gxd4R+PwVkx6oTF4IvDQprFf
	 3eNNfYzse6Ub76+TpPO5DpQgfRm3mAh+pr4qQgX1jRXrwGP2AGHw3CZGpSeVUeWFaHYFI
	 eNc3TdEl7vY3IUKb7lF8TMVEpbZyRce7n7x4zO9/QtJRtZ0Tbsz0WdYW2jLG1xI7uy8bJ
	 2dRbiN3NHayZD2BF8YmIktDp+QSLYz7AYe1h432NBZEq30gHL8oFdLwJMFej4l8drnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExvRmLP1;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7B6606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 11:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExvRmLP1
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d03bfd477so8835321cf.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 03:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987747; x=1797592547; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hCcIOcZyWPgVaQg2W8yxm5xraDv+BsOnx6s3H4rVZoE=;
        b=ExvRmLP1X5K3uK7/V0UMsL1sjfCgjZ/xvWUlJ7RxfWYR9n5gi7gapl8noiq1l0emKg
         nZD+TkjihJj3gAVDoYZmG3QlnrbkgxX4DtObX4+hlmwWZpI6K945vE7biEoN4vUGFX1O
         RsIaqfGuSpJq5P1+LRZWdbHIh64nOnhI+eJHt6Ub9PqjGYTGDm+B0DVAVtEX5VxIYVtw
         M6Gm96l5XNoacswq5zB0oivr0ltESG3CmObLweeQx9wLK6J0vo5DU+DwrIM6eoh+ksju
         PP/m4Zi4oXdRi985LLsRpNdnAc7pILCFpBgAVYIvacV5EUS3+XGx8RvUlta6+chdJoOQ
         RZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987747; x=1797592547;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hCcIOcZyWPgVaQg2W8yxm5xraDv+BsOnx6s3H4rVZoE=;
        b=y2Q8Zau+0dGfojpn9oVciIkP3qL9cfROj7piaC5ADkI24EP9SpuQRz5yLKShqZtUyO
         vsXA6+nBCSz9WIZFxglan+D1EyKL1yxydiuKQtX6Al07ODscWle4NkK0gqY0lyBFIXLf
         s3TG9hBvJFB+eYJYptXUGwhjcVHGgx4LtNKFAtpCAJbLd8CpyaFgPtCaASbaN/exi3wc
         F6Ge+sY5d22wB/YhuXj9/RsJGmgZoGIhSn75MTUNlZowwPwcuSLiAMoakWlUkYM4ZIZG
         1tmKdJV19KavhRgCBRfkwSslv6IZ0oAukb4MMfTc1V8i5PPYK7UqjfoDwK84oJJu6CQI
         x/SQ==
X-Gm-Message-State: APuU4Z/KsyWDFhwqKqIMSVKnWqnT9nl0Mw9vBbHm4qM99lngkZwhLsNA
	25FO2AOOzbcpOdc3FhNmw3aW7bzZuenUz9q2XM/sMrqp9k0fzEeoGez9ce8YPEuc
X-Gm-Gg: AZFdTZcEmx46ckJT48Vt6enGJTUT0B8oecTkEuBrrXKRZXOh7u6uQSL4KwYXbu09Bsk
	BNi4etKsPdvABxe9fAHs5eghrjwEjE679WwBKNXgyWSYhBUQNOlsVHxi1y9odzR0JX0dFD2OLaS
	H0zaHLHfB58M695kahjndMsR8yDCZb2ls+fyEAZP2VbYnoPmt7lK+Y1a3LJBl84nTR3HZIBWI0z
	w5bhslBjSezPJ0hhh6Q9rqucJ7wmye7zdneSzE8vnNmqDCP5ZN3WasTavjSFL+WZPj5MfQMG39x
	JUQZEWOQxgZ3oe5sjRa3JWv0Ys7MBJ7iQa+3letwityZ2tWnQXfrNOjDm1na/s3CbB2BZ9/5bJ+
	gaPheA14lYBZeP1NKi1EcExCkprl/5s8blhXCD5jp1DWkFq1EKu+xiVZz8pwyf/eb+rMRc6au2j
	HI7MHSINieYIDKxiATWgAtvv4kMl/Y8YnUj+EIYKmUZaMSHtqN1KBLpb7ERmlhcq/IRuMNakPQn
	DlziNw7+1+wjdcFVY+4DWEnigDCLFLluZdls8t8rwu6qVxXR6xGBuo8KFRSQg0TykBqPC39Cd6F
	xh9G3T78cQ==
X-Received: by 2002:a05:622a:1391:b0:55d:80af:ecbe with SMTP id d75a77b69052e-55e990ffcc8mr41404531cf.67.1796987747500;
        Fri, 11 Dec 2026 03:15:47 -0800 (PST)
Received: from [172.17.0.2] ([20.163.246.209])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm15082151cf.23.2026.12.11.03.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:15:47 -0800 (PST)
Message-ID: <6b1bdb63.5da39d67.271f33.cbe9@mx.google.com>
Date: Fri, 11 Dec 2026 03:15:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6293641709174798449=="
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
To: linux-bluetooth@vger.kernel.org, daniel@makrotopia.org
Subject: RE: device_schedule_reprobe(): core helper and conversions
In-Reply-To: <72876c5ab1556091a966283212fe6d8dd54b2462.1796941620.git.daniel@makrotopia.org>
References: <72876c5ab1556091a966283212fe6d8dd54b2462.1796941620.git.daniel@makrotopia.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6293641709174798449==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239116/

---Test result---

Test Summary:
CheckPatch                    PASS      3.58 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      1.31 seconds
SubjectPrefix                 FAIL      0.46 seconds
BuildKernel                   PASS      32.09 seconds
CheckAllWarning               PASS      36.80 seconds
CheckSparse                   PASS      39.32 seconds
BuildKernel32                 PASS      31.62 seconds
CheckKernelLLVM               PASS      35.51 seconds
TestRunnerSetup               PASS      772.29 seconds
TestRunner_l2cap-tester       PASS      15.84 seconds
TestRunner_iso-tester         PASS      21.58 seconds
TestRunner_bnep-tester        PASS      3.23 seconds
TestRunner_mgmt-tester        PASS      89.98 seconds
TestRunner_rfcomm-tester      PASS      4.66 seconds
TestRunner_sco-tester         PASS      5.71 seconds
TestRunner_ioctl-tester       PASS      4.77 seconds
TestRunner_mesh-tester        PASS      4.57 seconds
TestRunner_smp-tester         PASS      6.47 seconds
TestRunner_userchan-tester    PASS      3.27 seconds
TestRunner_6lowpan-tester     PASS      4.52 seconds
IncrementalBuild              PASS      34.75 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1343

---
Regards,
Linux Bluetooth


--===============6293641709174798449==--
