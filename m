Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662448;
	b=Q00SWeqL974kQuARXUHB5H994J6r6BEq/UAMD3I/Q/jkQc/jgLYqKe755mzoY41AjtRl
	 kfmdH9zv5od6xLEi7mNR3WfqyuIAso5szv2aIbWBQhDGBJFSfk4C6JDRmSrXZaYRaJNkw
	 WYZ7GYFRy3EYY287YAJUYKCvTCM5vWYN7MfbUKm9Cj0CFOYFP60hoBux4LYWrI3Oy1eHi
	 rZMfCEndmGh+VrMhJOQzLgY+7nieHbPfjUATXg3q3s+FpItNKzPI6gUI6kZU3PA0McR55
	 d5ydX1eaWbHtIMbnX1U2XTyIlLW3UUesXcUo8ZiW7CzQGw+C0qd1ADxjnEdwM4ypX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=P6eW+uP7r/w2Y1q4uuNbQynNM143WT1rl36UTHOmPTw=;
	b=l01YZKP3B5GSVrGispEIlTXVFecxbYckMMLjxf/BfHJKIm5dXaM3z+y4mMitkIyKCPNL
	 fXjiu06JHfJ4anJM9KJLvNXNzyjpO3mA9IZFCS0/XQrIDEzYX9oHzTReFmnrKeTNTR2CM
	 gcwrdvLHH+okygrwlmxGT3a5z6TDHU/DhjkB+H3Ce9p7+O9AHTz6YOEOu0PU2ekqO8T2y
	 mAqt05qSU9uowyrhr7kNJX5jNoqVFcQkt0FYA9rqlRT0BGPSSMrB3MgBrYTkaSG1GG1JS
	 FG1q9KhgdXLluMWnVxBPPFC2E7pat4qCBDSDqmV5ThVTlhYrOyfKjkZnQE3hWtjf4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRKwcB+C;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6CE606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRKwcB+C
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5364d86f7f0so45390781cf.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 08:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662447; x=1797267247; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P6eW+uP7r/w2Y1q4uuNbQynNM143WT1rl36UTHOmPTw=;
        b=yRKwcB+C1rEYsjtK0TE1wMdcfKP/vmK1o5mJynblgX4LFHyp2nW1KbLJrywyGLp0Zl
         XBz92lTk9PiIb1kl0zu3puNxw7Q7AYkltq6e7yV9aPG+as5X11PlsLsEfJav33LozLBN
         V44UMl8NDRxrrjEmyC2nI+cperI9675r0BSA1xGMfHkTuD7UTBp2qGMeQ99LoFiKbFKW
         ucYyyeIB3aA9AejA0EEV7fvvcDRP+kHkwTUKJ3xOIH2X9JgiigbSTppajN0xmuYzBc7p
         Jp4E7mTc9H0cKONIzfDd2bbsx+kMYEWIwKmYCNmfJLl2cQDmBhocXLwQFsHQTfSW+IEr
         6k2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662447; x=1797267247;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P6eW+uP7r/w2Y1q4uuNbQynNM143WT1rl36UTHOmPTw=;
        b=t7DVGZ2h8t3TxSicYR47cWoRL35y0lTuKwMs5E+3FHNMCXorEPTwazJ4pn8QLbLKpY
         Snnc3uodClN1YKKUF3ljILtVxHLDDzbPEOOm3xZZDI/DhWn8PbeAiqwTZFIWobfHXX0d
         9cqoSE9nVeY0coSqJPX6QAtLtCVw2sPiZfhYnH7d8s6GYWZAnA+DO2Clpb8CP6GNfFrS
         1BoESAlqP7SKcMAZ3de/taH+vmDo2N4hp/udFHKmz2nq2JjnNfyOSXhPXMonhEaIprJF
         M6/T3Xo9AHacLv+KjBFzqFq6sTkpnFS4X390NJxyTCqqHn0xpWjwr+EdFkj4nXtaDUUR
         rWgA==
X-Gm-Message-State: APuU4Z9aBHUA20A0BXzS92/dGlsb2vpuyi81okbthIdQm7/+Iqd1UmTf
	P514rTSEO58EhvuD0rdJGqtaK//cxoxN4XSVilzrvMmDEOdKn1XcaM3K3hMhIQ==
X-Gm-Gg: AZFdTZc8aJ9zvWkJDDn1qkadaeRseQBP2ST3vB+WDU/BYNvc7ZcRxdbrT92vRuS86H7
	YXpx6Ex4t1YpapJT6sbtEt5bb7jj5ZfubTIrEzshAhcXm5nxh52PegisjcOTo7gAOOiejuEKKhe
	eZWaakFey7gVTJkv6PNzFT8+jccaOiohEO76AqUd1aea5bNAek6f04z1J4NlIM60iFasP3KOSV7
	qedm2yaqvgjdZ9anl1ZPC6eQsU0eNRb/RKk4nciVOxQRTHSgTiICejjDK92uJPzCSG9R6Xasfxn
	J6iUrNFDZGelXXR4b0izd+rbe/x+/OPE+NcYTIqPldrUU48NEWg57leAj1G9uWPmftPV10EVPXK
	NxYWBlQQ6YHtzGjyuJyxY/AyoOlyjVmmzUWk9xsztp9ixt4xammrbx2ApcqM+/3e4CqXvPNZBN7
	V34oRLk/ma5aGa3gADEJdfkJ3OmrNXOnAahbAjLFw1wnUzNHe5ZDKXV1T7w4ZjzQxqZNaTb2SIO
	Z7mDgfDAYX0sUCv94hoJ1+OV1wC/W+gQR5g2U5a9NZhHysBwHWqgUV9sMdbMm0=
X-Received: by 2002:ac8:5e09:0:b0:536:7220:1d37 with SMTP id d75a77b69052e-55e38d6437bmr164700821cf.55.1796662447026;
        Mon, 07 Dec 2026 08:54:07 -0800 (PST)
Received: from [172.17.0.2] ([172.174.191.9])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36686f9asm96362451cf.22.2026.12.07.08.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Message-ID: <6b16e4ae.42d84360.11cd93.626b@mx.google.com>
Date: Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1882125125985920756=="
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
To: linux-bluetooth@vger.kernel.org, xiaqinghuan@mail.ustc.edu.cn
Subject: RE: [v4] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
In-Reply-To: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1882125125985920756==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233895/

---Test result---

Test Summary:
CheckPatch                    PASS      0.64 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      24.06 seconds
CheckAllWarning               PASS      27.49 seconds
CheckSparse                   PASS      29.28 seconds
BuildKernel32                 PASS      24.98 seconds
CheckKernelLLVM               PASS      24.77 seconds
TestRunnerSetup               PASS      567.65 seconds
TestRunner_l2cap-tester       PASS      15.51 seconds
TestRunner_iso-tester         PASS      11.60 seconds
TestRunner_bnep-tester        PASS      2.95 seconds
TestRunner_mgmt-tester        PASS      85.68 seconds
TestRunner_rfcomm-tester      PASS      4.20 seconds
TestRunner_sco-tester         PASS      5.21 seconds
TestRunner_ioctl-tester       PASS      4.33 seconds
TestRunner_mesh-tester        PASS      4.20 seconds
TestRunner_smp-tester         PASS      4.06 seconds
TestRunner_userchan-tester    PASS      2.97 seconds
TestRunner_6lowpan-tester     PASS      4.11 seconds
IncrementalBuild              PASS      23.91 seconds



https://github.com/bluez/bluetooth-next/pull/1300

---
Regards,
Linux Bluetooth


--===============1882125125985920756==--
