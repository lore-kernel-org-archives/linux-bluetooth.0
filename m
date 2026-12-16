Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462815;
	b=BUyOPhmaGNCX06B2AzhfFlUkIOTpiHSOb2Z19Exod3+6jP0KgcKJkm1Y2WYYowaMLEB/
	 zcIdg6twhbLmoHqqtw+Rw57Hi9M1Alm1OpvdgW3oQ4r5zPFpa4Ta/h2zLnwR7i2RllOht
	 DnIkbApamlXZzY5WxthHUIPz1UPVLiLsFaPGf4bLzXyPDjtQ0g2VcxMHAjQbeTF+i9N6I
	 gPe7EGH/T62oc+oADEpkoMzqzfzyNaksQY4o/dCWovwcywz+yr55u8rqNEQujeOTnWOmd
	 Bvx9KcGBjVPS1e9hqeiXsqyXM1tcolFeFuMr/dRjR8I3BS2EXrfhZqq79osoJ/4EJ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=nraNn7nycNIZXwpSFlqUxVku+GnK4l2g8NTmVmuMeC4=;
	b=h84fdZkRA7ii0SPq/XNZNDxHwDdWnfaFlzg0iVuHRNnwytZkMJAU3J9QTEIfmPpe8f9X
	 aPXglVgp1l+jjsQQay6AaH9Ti3fDuM1pANVDpQWLdYWy2AHbXR20Ec/hnbCZSRWGc0fIW
	 nOWg0LZmGqZzwoNM61PkyvJQIYDGauF+Wl5+y0F9RWjT6TSlan2LA/1YuxPNvbjJ5ME0w
	 bCpNT0sOkmw1wFbRQshz5xRcWcKHgAdWYWYqj6LBL6rMdEDxXGrgWJbNizGLNRiVa0UKq
	 M0CL/yift9xpy1D68v5LpVfpzU9GZCCeSXodgC8T5cWJIlnYGNqtrdRKAU11/1sSEpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpEscBi6;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE65F606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 23:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE65F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QpEscBi6
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86621a2b4b8so26284a34.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462814; x=1798067614; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nraNn7nycNIZXwpSFlqUxVku+GnK4l2g8NTmVmuMeC4=;
        b=QpEscBi6FdSJbCLgZUomSmktnRhbiYZI9VRis9oGI0yQahdI8qIUAa+Cn7gjyv5Dde
         qxFxmI68e2iGhsOFgyxIAWgZq4ay0W0TpkJRyYTJ2HPcoTxWGIfpy4MkAUMfPsQjMe6M
         hWr0Cz4HrDv6ay856j7STEwLf3EzYX+D/wLR+M6pX0hJ5Eozg2PWArG/+gGVQ0QF4Ry6
         fg7XRydOswXE8cxVKOmmRzi7jhpu0s5ZTwtgxp0j3ptWM793qc3o/+LeByMFCgozAxtj
         qFHCdeiHPR3/hTWXh2ASYcwccufaM9oUB04U0MUWJKzjoUD43iwW39HFE87W+7keuwOF
         wd7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462814; x=1798067614;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nraNn7nycNIZXwpSFlqUxVku+GnK4l2g8NTmVmuMeC4=;
        b=l+2wB9Ss0X69fHuXTXx9yG0ChZUs9iROe6j9DvWDWnbx28fCB1Z6nVhW9SbLOWtuad
         lydQzKMU6FV6ZE0iyBtHNNVi3+nFtUuzQkOReWi7SajbFejwu17S5nut7JLcJPdvyi8Z
         LrFzckBnJ6uQWrTFnQdng5PST1D3AFM6UiqChW/cj2ws+zYJerzFeV5GDVjDHP2djoYv
         lkaVSAwvszRUFG0Fy33ul1seYOeBbBTVss8qMP3yYP/Ri7y16pxCQ9M4zYjI/eANeug2
         mZKhq4L7KZXtrdIAVXlh+SZgUsEVo5Ar101WsxMIi1AYGeHMrpuRxx+7oPNMcQ4DLaLn
         UdHQ==
X-Gm-Message-State: AB4q+uHlMyOFOCwJD2a9bHHkOeLUmetfacl4K0JTbKbNQ4Ub492qGlSM
	PFvlrDexS+Oid8yjm6AnzVMuTz9ljsFy80+FmwVElAdELyyCLv7+MubjgzfNoA==
X-Gm-Gg: AZFdTZfOvd8SHABoW6rtipCSdJgOmqGfftG56qC15W3UZmpzdTSVVLthjFksI+jveWd
	nPcJyMGYe9LG3kqcOb2UpcNcY8z2oJ4DwvmEvEo9stFw5T0Lx/Ca7FFYOVbtdT++JhXKjmySvnx
	WafxcTHTlSAj3e1B4x4+nisT40Bjz0hetcOBMJLhXXtfm2ihGgRJk1vyoKeqExsrrXAXgsaQbVq
	p9wgY/DTvnxwNQTXfif886XdPINSTeZCYhZhL6+J0YaZCa6pBE9SIpxZnUVBbZy1yIWrST39EEt
	azoOmXt04o8fOdQ0xb7uGY4D59SuMcVjxrzNQVwoRmVoGnnlbrGCOQvWYpQJ294KVRfjYyooRGT
	PCA1+Tt/iuFppeRT1HwHbwwVjUrpkzNNK9MRZHH1QGUD8rc84Ar3/kMLREEPg2CsHCxaGlIc+VV
	hOlw1C3wiKb4B0IawrtkY37W04iN/+AA9lmlePlM7HTROjhrG4ElHOJ8GOG1cjgPv8IEBJe3zhc
	NX6n3XuH7zbEujLGt+N5ytFUCL0PO9HNIFBiC/uTKA2qxNLj+mYNpHRl7d7aKxWOsSRJ5x+peEl
	tiEBUt4=
X-Received: by 2002:a05:6830:681c:b0:861:5b84:4fab with SMTP id 46e09a7af769-866304ac26fmr105260a34.27.1797462813640;
        Wed, 16 Dec 2026 15:13:33 -0800 (PST)
Received: from [172.17.0.2] ([135.119.23.4])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961a2b50sm7248361a34.14.2026.12.16.15.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:13:33 -0800 (PST)
Message-ID: <6b231b1d.00e9c3a0.3fac2.68f6@mx.google.com>
Date: Wed, 16 Dec 2026 15:13:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1605916585360712983=="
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
To: linux-bluetooth@vger.kernel.org, leon@kernel.org
Subject: RE: USB and other fixes from device trust series
In-Reply-To: <20261216-usb-fixes-v2-1-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-1-a9e33604eecc@nvidia.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1605916585360712983==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245759/

---Test result---

Test Summary:
CheckPatch                    PASS      12.70 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      4.90 seconds
SubjectPrefix                 FAIL      1.73 seconds
BuildKernel                   PASS      23.16 seconds
CheckAllWarning               PASS      26.61 seconds
CheckSparse                   PASS      29.82 seconds
BuildKernel32                 PASS      23.52 seconds
CheckKernelLLVM               PASS      24.07 seconds
TestRunnerSetup               PASS      555.31 seconds
TestRunner_l2cap-tester       PASS      15.83 seconds
TestRunner_iso-tester         PASS      15.84 seconds
TestRunner_bnep-tester        PASS      3.02 seconds
TestRunner_mgmt-tester        PASS      85.20 seconds
TestRunner_rfcomm-tester      PASS      4.31 seconds
TestRunner_sco-tester         PASS      5.29 seconds
TestRunner_ioctl-tester       PASS      4.37 seconds
TestRunner_mesh-tester        PASS      4.23 seconds
TestRunner_smp-tester         PASS      4.12 seconds
TestRunner_userchan-tester    PASS      3.06 seconds
TestRunner_6lowpan-tester     PASS      4.15 seconds
IncrementalBuild              PASS      59.37 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1393

---
Regards,
Linux Bluetooth


--===============1605916585360712983==--
