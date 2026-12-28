Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450171;
	b=x48dMAMqHaqPAWEALjZAtQrY8jbA3ALHvlCErPIcIIjCj7TVdX9xMB//TeaC8/GxK9mj
	 0nGwXKNIsmXHh3vQ/qEOwSHK+AxiVMHYyp3mJmBRejZokCnzjTTzCmYtB9NXML6mgUY8x
	 Z0bBg7TvPZoH6R+cyiOVMbq3Nt2sU97KGBYdsbyL8qmm1HDw3x/ipWVf3d/fkxsAlzorZ
	 6NLcvw/m25fcI9NfO7HWTmNEB0UnfDIPRB9AnpQ5j5cIy122HlInzcdoGpq/Qp1MwsGGi
	 x7AzqI1xhOkPB4eCwFvxjehHeUN+xv2MPxbNsuXEbnrOX7b4D/voPRgataMeEuCvtPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=dXqij8gBzAdMbhc796qcIypYu1x19fQJNzYzbzn+ZgI=;
	b=UiE6nsogfhiNAFDCXSOthlBi6gZgSL/zGRdV0q5QxaBnVHv7E9EkuLydbhDA/7djEc5Q
	 6Lwv5AY0u/yq75Xlw7ApFuqytDx/oPqe99T5Z5P8weifiwcjUkBkA3Z/HF3ySgqwmJcy7
	 gKFCca9O1Gc7x+Nvu8hUABKRrCvPN4WB+J/o0JddbIpZA6p44bWA+Anu7/LTFjlO+uJ91
	 KSXAD6QJ1CNcLjcMnJXSezPLO4PT6CShAdmb5XTpoB6yLoiBPBmYZqAXNzuRHRJLXaCls
	 Cx74XnU56vuqjOGVRrmxsXPgpN9CAJ6wUOAAIFEfUrn2kb9y54kcZvPMRGHDlChX/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me76qHJd;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB54E606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB54E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=me76qHJd
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560203069c7so57196341cf.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 01:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450170; x=1799054970; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dXqij8gBzAdMbhc796qcIypYu1x19fQJNzYzbzn+ZgI=;
        b=me76qHJde/JYtaz9R83+1fjbdnmodL0Rc43nUMs/24lN2F0FJhZX1Hu/uttzy/WXEB
         popNwDWmXBWgFw6bcQHh/HrI6fFNAlQ4z2k2DSlj2i4s7rd96XpAIQy1e0laWYzGZr2Z
         A9H8Kr9FjwTXdIbz+7QjaJHOCNr0i6h/lafNzHO1mW6ILKx2mRWkD2OlWqJ5gtyCDxag
         ZR7hUonxDpYhzBCEGdUtNb/81HUwn68RwT2S2Whlym90l42V8qAPVgXx0WuNAdHWvpxP
         ph5OMV27MdrqowwMBGjWS+5L2L6MQWNqM7amflZkqr6CkAlQBXUvbdxll76sfz5fw6IF
         rfIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450170; x=1799054970;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dXqij8gBzAdMbhc796qcIypYu1x19fQJNzYzbzn+ZgI=;
        b=MeRuqNX3EGDHJcjEb7in2hpJJnEm9/s8N4WKTVoFU2n2wUuOWGc5AFuwLvpVY84xim
         QI5PfkQf+c0HprL3+H7oEd8NZXLS5KEHV4vcgmtqtpyzeTXnnGgzaPw9+ExwcXVndLCC
         uav2JipZvCV1CQwk6EoRQBV0W4xCaEUM7bHOEZsMP58tOtG6Jhe9xXz0kpvNhbOQg68Z
         /mM8K9jhk30p8E5XJjWcO5N8KBddL+wWUc/ErI9TG3aK5Ow1GdzO/JfuncY1McljILYX
         KxNVG4VG/jcehZ8nBiMF14oFQyC2wfVDI5/BMVhdTAWPOFDpjPRxU2BIxbnvdN+ZlU+k
         Z04g==
X-Gm-Message-State: AB4q+uFgtpUwYWOIp7Ajrmp4jikZzSAHNdtCP0PHabVoB7HW8GZWLYhI
	klzWlzm2crowvIlyBgmbsoQeUI5IT0UvDZxBbtYEujNNhdmZk884XL66fkub7A==
X-Gm-Gg: AZFdTZd3KtQfKY+RibRstvWPyDEcgdtugNxL+Z0OxxPQkFA9HVzaBr+dL9wSvd2AK+i
	FcWAsIKzLpo0BCDUA2d7XZwKlEgUve4xURcpua/2i3GkAd65x8LTCJjwd8oz2qKNXlQ9dCVcUBJ
	vuGpG30Xes3zBFvYl3Z4yby2zleWG7uAE2va9YoRoi5NshP5edDGQh1plQBILu8ajcZPkRmqpwa
	yHUKWPVeHISanQtoOas03kZBekSBW0LaQxLuFkesECS8kTgC5e9o6oxtlf6OZon9PzOmHDzzSs3
	PKv/5pMBSdM+sBnpj+fFu9CIDRxwuQyNqynrSBTfF7GNiUkCCEpfytHbFQmp0DlBZENTDufrm2c
	d+JkPY+UoBev3sWZmURmXQp6e3KfbSayLhS4vFTAsk5i/jq0nlx14Kd2mOJ2C3nep4sYz1wtCwl
	L7v6KflPobNdKpBS0ToZiotT14X5e+VIvBpENIRNdyL8ip5aLtxXLhmWH6+vRqy66ZNt0sLT0uy
	qEUhhNqsINxGRvL1K9L8m657mW+l9YLI+rLlZ74YDH7tXTsDXfs0QeGk8fmVAu0Udj1rI8oeKDC
	4hEmQINqcBTMoXN7L2zeaW/AIDxZo5B2mi2B0DG5Ivw8ppX6gpm6JVk=
X-Received: by 2002:a05:622a:9010:b0:560:4f82:c59a with SMTP id d75a77b69052e-5608f4a624bmr251039021cf.74.1798450169758;
        Mon, 28 Dec 2026 01:29:29 -0800 (PST)
Received: from [172.17.0.2] (ec2-52-200-10-122.compute-1.amazonaws.com. [52.200.10.122])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm223416141cf.24.2026.12.28.01.29.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:29:29 -0800 (PST)
Message-ID: <6b322bf9.a1ee243c.288c5c.8231@mx.google.com>
Date: Mon, 28 Dec 2026 01:29:29 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2960933296893633188=="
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
To: linux-bluetooth@vger.kernel.org, canerotellie@gmail.com
Subject: RE: Bluetooth: ISO: zero trailing byte in iso_sock_getname
In-Reply-To: <20261228082217.47488-1-canerotellie@gmail.com>
References: <20261228082217.47488-1-canerotellie@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2960933296893633188==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255141/

---Test result---

Test Summary:
CheckPatch                    PASS      0.60 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.29 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      20.77 seconds
CheckAllWarning               PASS      23.62 seconds
CheckSparse                   PASS      25.46 seconds
BuildKernel32                 PASS      20.84 seconds
CheckKernelLLVM               PASS      22.46 seconds
TestRunnerSetup               PASS      485.23 seconds
TestRunner_iso-tester         PASS      16.55 seconds
IncrementalBuild              PASS      19.80 seconds



https://github.com/bluez/bluetooth-next/pull/1463

---
Regards,
Linux Bluetooth


--===============2960933296893633188==--
