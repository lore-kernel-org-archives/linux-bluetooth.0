Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350207;
	b=hwvCT7SP7mRs1FBP0Nf5GR+LmI8Qx4UA4VkO5AJ0LxpD8sq/Rhx2fNiZg8HPEqPpHp4f
	 JfV1WUahEcRo5ArguO+uIA423Is2o3Q7HWHr+2haMKHhr55hxRUv4CwlUFU4Y5AtXg1bg
	 4oA5/tismu5Ow50ui+Cg+f13W2ADxK810pAMIijtW57QDlJvVAEGbq3igJPxN3oWnsvvs
	 V2R/NAK+RC5/xwwMAohev2J5sNMFXP+xHWaXO53zHqGcFznf/iCTeEvPBzUG0KQsv+45c
	 M+Ak/p3TMfIaMJviRuBWac0YqTm4fMvU6xHD3H8f489tRgdSM9zvVUz5FdGd75s/Bog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=B+T2xRQfBt4X1tcVu8YT+IWMd/mgk9Ib0qsmuvuJrVg=;
	b=OrcZaAyXkrsEEATAe9JgUkNtMijoKDtx5d1zFotplffrXYdN0zI5yPjhUlmSo2ceZhx8
	 PwG4jSmj+mVVXDwuVOmjZ0plCpFvDfSC6cLkYIQUmKKVcCjDfOPziBuCg5aCh9FR0tzXh
	 LUE6ViZ+39ISPZOxa5HR4zCXRhBlgbQMu0mFPAOW2sZBapgxzJa7SAWAoSQ5MfFkrmafR
	 RAg8/SHzsuC08lVTquBIj6bfOfmKZuAm9dip19S80h+nCcljpAPIgksSgTcONwYbon235
	 8S/bzicpRaPRefh+H5Z+x43v46mJuo+W1IH2boNSQOBhfD86MP93sM07d9HDJJ9kIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvO4YYuM;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FD2606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FD2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvO4YYuM
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f07a960666so4746805ad.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350206; x=1796955006; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=B+T2xRQfBt4X1tcVu8YT+IWMd/mgk9Ib0qsmuvuJrVg=;
        b=tvO4YYuMYLm4LOneWL41TsYRjrhcrlg19P5ft8arPB44QoQn0Z5CIX47rKLu76JhVB
         wBqo13Pam9o4M3DAg9KuMrKZP9gJ4YivisLlGe0JQ4gqq5PKF92BeW182026VD7MWUOl
         Z+5pusMHnd8JkmJBTcvzxjccipwo7I76LKlSHffpG1/1LgWMASlIK66XgRsZ5sZ9Z8xv
         KFgLNQVS6nl4Y9qGD952D2c734ssCjarAV81MNob29BsNbURAbS04f/IliIc0AgIZ7kP
         s/OfKrkATcrCmDhnPCJZkHFFsI00N5tBxeHv0+kp09pjyJ43Z0PmmDiBrQw8ggv1aSZd
         da1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350206; x=1796955006;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B+T2xRQfBt4X1tcVu8YT+IWMd/mgk9Ib0qsmuvuJrVg=;
        b=djSx+z9ekIZBVAKQf++RqJAW7tzz/Nz4qscL/cY2yGIrMeKxaWoJhvDe7LDX9j3X25
         H3gjXrttt2FIPACeCqZBBVNFdtlKWRAu4hU/nmXBVw+DNW79DhYbZC6QA44eF9hZmF5P
         lmeMnSoce0BDmirz7G+/Q80iXdwL/CIUNmapupc7hM24XuuX527XOorFkNLxyTfc8yYn
         Mdq9qhpQ5eIM4ir+5qRCUdBhHJ/barH7TvHCdi1PCfRfvt+j7/fLaDIpfrVAorCBGlqC
         liJGQeBX/LiGmKF8IA8x1Id9k2NkPSGLswLPNo0u1QtMqSL/YhhrsJO/7drhbz/Xa4zA
         yf9Q==
X-Gm-Message-State: APuU4Z9qiAy81Wcuu5AeEpcX2o6p34wwlJgZSgVkW/vZmR3TOCOhGAQ7
	ONgGMvbc8d0JXQ2Qip3U1g4oUhmGRW2QVuDfECLD5jweIrVvkhvSEU0SEnmjDQ==
X-Gm-Gg: AZFdTZd0tdjAQbo7gtSSherHPLZE01nOhACowz1oYMuQsHUmpwtXGqIm7vnpaUrifOf
	9nmuaN3uJAX6ISrTiOmfABPYxZzCUs198iLTpnBiLyW7HqyloY2XJsNB1c8RrVo5tLc3ObSkxmK
	EQUm07/+sXenfWXUwRQ8YIawKfQp/Hm0oh94mwemvNUMFePhJMjjjgIQ0mmDtNm7qoPytvBBwo2
	vH9AYn8334kKLEbO3Mn/zcnJ9lNLSGdot8tcof9vv6o30eeEgRb31nkVbo2DRBXJm4edRJSWxFI
	m25UZcp5w3mLpErrEOM7diCWbmopbwkoXgUw7TIU3QitcBp3pMrzMCOd8hZe1DEopplD8tPyvtB
	KCNSGqNQBfkbrzS65dm1pTHts6wQUVqw0fR7ekGeMx52iKO+u+61Ra+4Tvh4bzwmV7EZrZj+UBz
	Nx5qQDpO2Z72MJyckXbZEShICl05sr3/cdEDw6AGxPMQvWrH+BKHAX6W+O1HyUbfX9ipCvTgOYG
	UDMQoBEIB18PDYW9HTDj+4PFtnkZK1uKknXc4TCIeCGZCtkOR+QIAXtXZReJWB7Aa4m274xCFIG
	kVVAqOT5mpb+g9Rf0nanOYWNp8DSGtgPulWY7MTy
X-Received: by 2002:a17:903:4690:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f1ba16fa6cmr4786115ad.26.1796350205713;
        Thu, 03 Dec 2026 18:10:05 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-139.us-west-2.compute.amazonaws.com. [3.42.157.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac04sm2760455ad.20.2026.12.03.18.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:10:05 -0800 (PST)
Message-ID: <6b1220fd.b4c5c36b.3c2723.c544@mx.google.com>
Date: Thu, 03 Dec 2026 18:10:05 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2885781578341784589=="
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
In-Reply-To: <20261203184044.134357-2-cochcoder@proton.me>
References: <20261203184044.134357-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2885781578341784589==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231010/

---Test result---

Test Summary:
CheckPatch                    PASS      2.18 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.30 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      20.77 seconds
CheckAllWarning               PASS      23.91 seconds
CheckSparse                   WARNING   25.24 seconds
BuildKernel32                 PASS      20.66 seconds
CheckKernelLLVM               PASS      20.35 seconds
TestRunnerSetup               PASS      480.91 seconds
TestRunner_l2cap-tester       PASS      14.31 seconds
TestRunner_iso-tester         PASS      11.71 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.60 seconds
TestRunner_rfcomm-tester      PASS      4.40 seconds
TestRunner_sco-tester         PASS      5.41 seconds
TestRunner_ioctl-tester       PASS      4.47 seconds
TestRunner_mesh-tester        PASS      4.38 seconds
TestRunner_smp-tester         PASS      4.27 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.34 seconds
IncrementalBuild              PASS      31.07 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1282

---
Regards,
Linux Bluetooth


--===============2885781578341784589==--
