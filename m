Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206413;
	b=GNxJdlq2ugQdf2msn8xAYPd9S9yau0b2DBtpnJzxAZRL83WPwx9S4hOyr2Bffm8oWE2A
	 us1z/B9k8BcY1ecOupOLTkjAnUGIacX4Sur5DcGyZ1PhXiwiwQGNM+z75DEgtgtczzI5h
	 ww+QbUzCoA6tCWKh89hMaCE72ME2Q619FkdtrJmMcYCW+0fLbTCcfgMldAq4Ci8oJursj
	 Zf7D/Vqfuf3aKYj5jcYs5YA26mOK5dmqwnmHQGSXQZ5aoX7Oh+JhSn0toefOoyZXmefXG
	 UU4TEtYEti1OzxpI7SX0KlrYIRbvwCMMBY4dlVqEncba85w6Y+Sw7EOxzpgl2um0ppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=TObUyuVAXbg9IFDuYKwRHP651wOqiWn+wgUrUy9Vfe8=;
	b=amtDYa9VvKmJrr/wPUzKPPQtH8q6PQVDY4zNfz6WNQ7Cb11aRnMc2DUMToaSGMJmm+rN
	 +2WEp/OzaXr9d8fDD06dKNHVSrJSwTrXwkswJJHAvIAJxT/x3Z00oSKwFU+YUOuSqxRzp
	 EJWzfNReE5KyHhbXBEgmXGJkC2n+IMtehm6dNnCah4od05MpP0eoeOjE4E4l7D836lQP4
	 30E4QE+GAo921AkSK18phE9zYBPMdsH9NIGRCs5KfdC60zyho7xEl9AFDNuoWyFV4ahfE
	 pFOiXkga9nznwtpofH0ZYT6qa5o31w4wBgt6ORZrPST7QkY+UOSbf4wqvu98fRDAsRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfERT5rj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D85606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 00:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfERT5rj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7244278eec.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 16:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797206412; x=1797811212; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TObUyuVAXbg9IFDuYKwRHP651wOqiWn+wgUrUy9Vfe8=;
        b=MfERT5rjWnbKO5XPsI7qW18P4swgg5DFEacY8paONGTNK47q/p9X2FCED4ypXZ6BgR
         3cWUrf8vUoF6u4AJyxNW7I3J8PoJZsZTXZ19evQ81bFyQVraWqk/31DsCwDaNe/EdIA/
         Cp7OOBXdwVs8Pae6U4aoAZArKnJFyXLA2+loUAL2Pee7m9QbDFfW47/hHuBBkn64Jo/m
         Ij3ilMFMa7Cj75AHYMjstr32sY8IAHWv7/bKzyYkYTeoJpXOXL+m82eaXaomxlhzte0h
         zxMNjiOwTufWC7vEQQT7HHfYWnC4dIdEgDMVYMeKAeVyAH0JnkOVidZsfG8B+HdEGdTe
         mZUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797206412; x=1797811212;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TObUyuVAXbg9IFDuYKwRHP651wOqiWn+wgUrUy9Vfe8=;
        b=ipNPFn3kinc0DYDE4RpI/r92rnkEBHHRNeSnAy2x7qx+Ode2/H4ETsbh1A+ySr33kG
         8i4G9aWtgR5QXZNq5fSDwPcnk5AVSeKB6RbxQyRk2q8V0OrtA7/9Dx+byXlbhFOe1o3u
         gS/HH6rFeBuFWrQy7EBiiCxQ2Z9zJ0mQpxwxZujF8+SEb8hOnS6Jb4dMEJTtEMMtvYdC
         CqSxVR9KqulY0x6ytvQTV+JnvOdTbd6cJNNayJePDWkdC5YqjA28Zs3dMx+AbQl+/hNM
         ZAlMoKJTHHuE3OCAjZxNDTCM7EYDsAqHQWAdu4KWgiPfbfU4oZqwLrpZm0jJeD8xJ1eb
         jegA==
X-Gm-Message-State: AB4q+uF64mAzAEiXKtk9ElzwTid11GJsGmQ0vm1WgF5cJeRdHw2+F2TG
	fGbMSr0Lr/jn1y/9Bl5cq+GcdqKKKhq659lob/NIYRSwk2WSSWWeBvPHsHiyaQ==
X-Gm-Gg: AZFdTZfsiIovH7G7JdaKsbJRE02ZPI6rp+KoaFo/nW/fTQXnvLpTF9u09pauN5zaewk
	Mnm4NWMgwCg5iNHdznJEfRKrWgBYop4o/6Wfp3+JHcvW0nNB/+e+sfsN2CvNaLrJa9NiNjYo8pW
	21+j1ilv/M5c6qmNWXlAQ60mAPOVvW1jAO8tqxQ7g0CbhyAfJP9BiSv9r1CJwNpu5IDyIKUtBs9
	d0S1wrQ0gw49Dne/wrtEy7zZtGPmCOD6t9iW6Z8BKELfBWysQk9F9ZSEMjLVyZbFm0iiLHPEX4d
	PQprx5VnaQrMogpMHkK8+pSXL2AbYjCTHxpKw6cUzmmq25sseGUZLj4bGxjk1jrEKtxJwNk+bkL
	trpPGel64n5/GNTGC0QLpLBPW5GDV8vP//awzqopPx1YzTrbxjAQYvaoxBya6Xvf1VPRQqSRXgW
	OI1bjs3A4bwbraJpa3s6HwRrmJ4nJwh4Qbf+xY+oTbLNmkbWy+zhgd+Sxz0qAg58lrjY7s7HiP0
	MwU5n9I4JiLsQ7m94xw/tw0GAwk4pEm3BanmV2gjHToEYqCQCWfhAPNbDnAVFBZwUO8Pljytgbs
	Gwyc6jCpEqg=
X-Received: by 2002:a05:7300:f602:b0:387:5b70:dd41 with SMTP id 5a478bee46e88-389fc981032mr6047514eec.35.1797206411915;
        Sun, 13 Dec 2026 16:00:11 -0800 (PST)
Received: from [172.17.0.2] ([172.184.214.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm23491843eec.0.2026.12.13.16.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:00:11 -0800 (PST)
Message-ID: <6b1f318b.352d1d53.28df0c.3790@mx.google.com>
Date: Sun, 13 Dec 2026 16:00:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5565652798979657319=="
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
To: linux-bluetooth@vger.kernel.org, viennaoffh@gmail.com
Subject: RE: [v2] Bluetooth: RFCOMM: do not match listener sessions
In-Reply-To: <179716486536.51964.6363875139685110250@gmail.com>
References: <179716486536.51964.6363875139685110250@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5565652798979657319==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241906/

---Test result---

Test Summary:
CheckPatch                    PASS      0.59 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.27 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      31.98 seconds
CheckAllWarning               PASS      35.60 seconds
CheckSparse                   PASS      38.49 seconds
BuildKernel32                 PASS      31.82 seconds
CheckKernelLLVM               PASS      33.27 seconds
TestRunnerSetup               PASS      748.25 seconds
TestRunner_rfcomm-tester      PASS      5.55 seconds
IncrementalBuild              PASS      28.85 seconds



https://github.com/bluez/bluetooth-next/pull/1366

---
Regards,
Linux Bluetooth


--===============5565652798979657319==--
