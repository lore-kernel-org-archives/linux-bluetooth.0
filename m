Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350766;
	b=bixnUCC8uTTBUn6L/IBfH0WVeP7xntLaUs+v4XHKdfrfZSlgIGkk4MJFEyVjbQJyiIHm
	 sdS9ZRPfbRcMeBHiklZ5kM3R8EV3zdGSb4KBhdWi4WrX5MTiGeF7Ou+0kpD99lOniQV4E
	 QK6PaFqW9Vyn4sdg57WHBUNEuznPtX73LIn+GWmrNb9SAhZv6CPbMJU1IoJsbWDDHVTnf
	 og5MP2Z0yzgXLh2RNu5AlBmoyiUj/H7c4ZF/bkA4/wUUchntgzNfxdCBWWnR1zx29A6A1
	 nPhPA3WwvP0z641Z2DuPakInuyyegsrFl611V3xZ6yQFjIaofFXfBZUGpnjLAxJgx2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=CVsxfAETUPuDJGrjAsKEvcDAYh7o0WDAL2iAX0IeIS0=;
	b=trKO24fhoNgoXhcH+5xRIWB1arJ0vvG8tiiefpbiv4uLNbTwSWoM77GMcRCXBCWzhf7j
	 wqb65HGItZpMd8tj/sLlQj8lYlsIXNNFEy8aLe+Ak+jiFcohRPvU+6PDzNoCdupS82+Td
	 o397bTuMD/n2+QKG+OIXoN+4YTODNBFK6XxbmXhRyCjDKXnz/srnnFa3j1YMUbzOmpV2a
	 L4psP+RwH+q0yQ5zy4GqyNOk+G+Plh8hTbhGN4cwFsdB93rWT17ZnUATbCHgCiv0ZKxWu
	 oMvbhxQWl8Zrl3UhhaFFLARhYrVg5Qxc0MrpgCvGKDbn4PMTlXsCtViQ8NOq2fZrBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaqxoQ4Z;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F336A606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F336A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaqxoQ4Z
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55e18e70eb3so5476921cf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350765; x=1796955565; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CVsxfAETUPuDJGrjAsKEvcDAYh7o0WDAL2iAX0IeIS0=;
        b=kaqxoQ4ZRCxfigmwrsSUnHqLTg7PAFh11e4xeAI+KCkeCHBUTzhoMwrNIT5Xza+B/+
         sOocLbavDapwEA/S1yQd1b4x+mABhdZcAN3fp4nnlfxcwBkXbaeXLk8nGMPJ6e1Cvx2i
         uPrB/lOpbiI1fhNQmtGe3Ug+NoCBtde8QbRhEQe88TBtPofoZK5+PxtEUjo059acxtgo
         QlrX8xEar4ahTwW91n2RGqdIkfAQW6Ynf8qO3jCpPSSR7yGiCQzNNdI0eOrjzQQH9+04
         +cYcRYZ1dvneIOajyRjPfz9ntrbKWOYZIUXEWdD4aiVHvs53IM48Uz/zZSYvXE13VlGe
         EEuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350765; x=1796955565;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CVsxfAETUPuDJGrjAsKEvcDAYh7o0WDAL2iAX0IeIS0=;
        b=ymTe7x78EF/p6N24uwAv5uQG08lsRkVNDniGSegp5ikrSbZGW5ch7Tv0OEpq7PkeXM
         0XG+G9UlyeXmd8Hj2ofSqEEl48NvX0oXyxtOikot9XVbtso0P1RKZqggOZ1Ok5jL3kFN
         OYPfVJML++Az+GatI/LsQiQWoIk6Ej9NAqXDZHLiTy8rxZ2ohfKppOsiD0Oy/UDTCxq/
         yWxraoVhk8p7aVz+RaXohzQivRujaQ5OweKA35WXwmzX2WWkDDxcUdhSELan5pM26ujq
         rCRjlLxCxv47sSmBnw0ZKrHUsmpGGycMPLCostWoTkFstCsnUmTkd6urqhjGebg2Io73
         6qIw==
X-Gm-Message-State: APuU4Z8JKJ6VleoFpNAAhtSpdFWL0tHBqM3aDWLliKLVbPBie/F+T0sR
	3bcyiMpiDX+KXbYpXcsNwQMbuVRNksISqa4Ic8n9MJPKx0m4E3S3XiRTHQfsFA==
X-Gm-Gg: AZFdTZf9nGvannnSR1qWTKIYzJRMTl9zrUON3SdZO5KgM/yBTC6PpwBI5aqRh4DWKd1
	6r6pgtADv8v9IDaL27mFmB0/A67wM4wa0J6EhI5E2S9WFzJ05c/WN1h5vf93NwvbCehyOZEViJ6
	hA5NyP+24Om0Pm1k8UANPQ4fFHmDBjyRc+ziBqBoTYOgsg3W2BoaFTXNY3m7aPWDI1JXJriO2rK
	xN7x8ScrVFv5lBFFZ/FmaSnaBIplcccjKBRL0dWCsoxZeng/02tiK4BNn9o3enE6lBB7Cr35YT+
	f4wdLZ+ptQaNp9x/bDFyZiPJmw8W6w5XutZ2MDQe99vnaktTmZ/1l2G8nvcPARJfyis+g6Crnza
	S7pZuWiXQBBclDdvoS7zsjjcnIK8Paezoo4GLl/Zadjg+JG3fNAuGFJKiVJ65U6sfQ9DY26UgGa
	3MsuleI5u+rexqlSJSIyiHXQPP4vZBzbXVi28jBaP7ZNokJnJVksFhoOpotc6kkLBrK6/q9Xl+h
	CJTOYLGNQGEcvCa/USbZ4osZdpNIpvPBVYkgN5QCI9HMqXVgCk0cZEZUukPHSy1
X-Received: by 2002:a05:622a:429a:b0:54a:e748:9dea with SMTP id d75a77b69052e-55e38d7e36amr8238501cf.69.1796350764949;
        Thu, 03 Dec 2026 18:19:24 -0800 (PST)
Received: from [172.17.0.2] ([48.211.211.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e359d0b28sm8864651cf.0.2026.12.03.18.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:19:24 -0800 (PST)
Message-ID: <6b12232c.e9a23c7b.1e7436.5cb3@mx.google.com>
Date: Thu, 03 Dec 2026 18:19:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2118223699160798474=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Bluetooth: Load LE connection event length hints through MGMT
In-Reply-To: <20261204010225.3029996-2-cochcoder@proton.me>
References: <20261204010225.3029996-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2118223699160798474==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231251/

---Test result---

Test Summary:
CheckPatch                    PASS      4.07 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.65 seconds
SubjectPrefix                 PASS      0.23 seconds
BuildKernel                   PASS      30.97 seconds
CheckAllWarning               PASS      34.92 seconds
CheckSparse                   WARNING   37.64 seconds
BuildKernel32                 PASS      30.92 seconds
CheckKernelLLVM               PASS      34.05 seconds
TestRunnerSetup               PASS      740.60 seconds
TestRunner_l2cap-tester       PASS      15.02 seconds
TestRunner_iso-tester         PASS      13.13 seconds
TestRunner_bnep-tester        PASS      3.18 seconds
TestRunner_mgmt-tester        PASS      88.83 seconds
TestRunner_rfcomm-tester      PASS      4.54 seconds
TestRunner_sco-tester         PASS      5.64 seconds
TestRunner_ioctl-tester       PASS      4.69 seconds
TestRunner_mesh-tester        PASS      4.52 seconds
TestRunner_smp-tester         PASS      4.41 seconds
TestRunner_userchan-tester    PASS      3.22 seconds
TestRunner_6lowpan-tester     PASS      4.45 seconds
IncrementalBuild              PASS      49.02 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1286

---
Regards,
Linux Bluetooth


--===============2118223699160798474==--
