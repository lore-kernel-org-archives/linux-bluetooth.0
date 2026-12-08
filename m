Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765720;
	b=d3mOHNseV1KGOivZEpX3Fq8c6mxI2GjieNAuI/9+6ioTpHotx9kjlptJBhL5kfkWoWjK
	 IkA0gFutxkFWf5xq6QKT88YTGIcx4EwZEcjeYtg/EEQIzt1N2QdzJMSBCEKjVdqKydDdS
	 sKYVSWXgaIIQCV4BQB9yyoylPL5yHvEEe315cBYS3ghBPE0522Eq/eETDnv2lET3+3OGx
	 Aj8mYRPJVDgWnYdLQxz7MZ/sxQ5STSwZCEJn3X4bVmv/VoJm1hm3Foa8bASQo2Q5jRWIX
	 n/tj2bhzCH95vG1wrtpGgtCf4ORkTFuP6Qj6G+o/eDxNFyWC0Y4o1KSy8dfelnMID6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MMD/5TS3TM+hxHf381qEiT58O3mceCzYTB9XWP2wBQ0=;
	b=yyrzymPZaWGzXK4QDGaS3Tyv+PaRcaLXDpLqkOhLkKMM62XvqaNTiMOoKPizgboE+JNJ
	 ZHIWeUfL6vIfVmn8mwH8Mq246+FdT5TDc45t66TORibvmMa56a1GMWVTNSZbtOj+htRFL
	 jPBkWNXiu3HXe7+27WP5SSi9niqxFgCHp7fuWQwS26e1zdju69e8jCgZ+qwTqf18tmxyb
	 1oCq5yc4sURF2D30Y0QRYot+magtSrO8M/g7Yp71povdTWdE1jAGYgVx1PDCQmRPeSd89
	 7GJGBvD6xKlkNg2tpbf9NR4+CvXTgzV4KtNAK+64eNzw9MAepqmSXgnlOCuZr7nHa4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3pe66JF;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A062606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A062606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3pe66JF
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so257440c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765719; x=1797370519; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MMD/5TS3TM+hxHf381qEiT58O3mceCzYTB9XWP2wBQ0=;
        b=b3pe66JFgCxWgJ99JT9s8rxqDRvEKi7j775q+Vx6KEnha8i4v6zdvDUSWva6DvQEn0
         Dy9tAxKm2oXkTZauHJz/c2n0ADoqywaJQtNuqPlmpWkl2d5Vi5XyGV8hQ2V5wMbFYWVj
         FA5Rho9ih6rYaoEtm80veqaW5EBOe2eBOroyu9hR7p+n7mG3zDzR+WTGgLIFDBAGtNo/
         lH6vE40xrgEwMEuxVaKxbd1S1uOi0JTMgxet7YrjEQIq4fzLcTq/vd3lappUQ1o0ABDK
         jZz72q5IVuPa/EWI5/v5l7lKx5B5zDugxt5pZgqz6WneNPqwIcrvJTNNZ1d9pZYzVWbr
         UjFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765719; x=1797370519;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MMD/5TS3TM+hxHf381qEiT58O3mceCzYTB9XWP2wBQ0=;
        b=rPIg8mKeMTyr8rA7G73mgNJM2dWVYnj1rwa9lYAM+SaKtIpx3zAq603kMJ8SbHTjAG
         kestrHVDaNnQp93iBOjD75IemlIi5aVkNrCFNeYnK1x4kGjuy9Wj5KJVmwd31pVStGGZ
         6LV0IN7PLeROe5pfD3Sp25+pLhVYrq7HxwrDhHPF2CDVgbxbhJLdibU9RF6OROMLrdke
         WYHiL6AyR2M5N08oZVJ6N1sWTViuydcGSg+ayiTUDrMkUy7UNAx+zlpYq6q4m3Eo233t
         deeMKCc3liFm8G74+Vu8Niy/Qfj64I98WHmjIz30x9TypLcEC32bUUL3q71OEfAUVIKG
         1mzw==
X-Gm-Message-State: APuU4Z/NaEVF2vYcA/jcHcEIvHrKrQxELKHEyUzS8ual6ctx+gpfxbvs
	RNtJNTZS2e+FIRs1PfUvig7BzVo6got4vQ3gCswfX4SABHcYY55qwMhgtPX3HA==
X-Gm-Gg: AZFdTZflDcCJ5z0Dgi3dhQWEkdeMTIOBhHR75TFwrve93EGm46gSv4v0RuXlPqFYAN4
	XeoQYkgEeVWP/5zRCjVIlvFkifaA0sTVMxLOB4ZoJYn5Z6bZjT/6TL8czIOM6MaT4q/kjDHj1oE
	rY+g+la5yW73VBH5IGkd+JbPPtUSsm6wjduZ5oVkTFVnKgFZTsW76IpKvwQYnzLhIWQ1YdWZdGD
	RG3dLn1tQgGiCwwMUVtXtwTAMiqFhoMzc8/+suMxHBPiRUVMljPASnvYVMBDoZGJYJw4aM7ic54
	JWdi313W/LB1N5UX0bxjeuCQg/IcHKXAlZM7ki7N1mkrKOcQV3IMV7Uhme/wj6lpjwywudflW3H
	AfEygCTaHip1ew/637H/xmg24A9Gf0KfqjOhMLFMsmAcA3EMj7Iw2WB4HNU7xcs5uDzGpgsVT3b
	xowKWNfTeUQnZSTlE9hgF/uWH5AkLvANmXFT7GERd7d8oOHChwPENY1EPyRY+dSsV9I0pTSJRHh
	5Uoo1lbO4QVYrBoErR4rtPG0+kK4za5+7Qn4ILPbB3GtSl6q9paAOjepA==
X-Received: by 2002:a05:701b:204d:10b0:1b5:c1c7:6a48 with SMTP id a92af1059eb24-1b5fe8a89d4mr388938c88.26.1796765718766;
        Tue, 08 Dec 2026 13:35:18 -0800 (PST)
Received: from [172.17.0.2] ([20.171.1.7])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm1411221c88.2.2026.12.08.13.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:35:18 -0800 (PST)
Message-ID: <6b187816.fa539071.34cced.5e7a@mx.google.com>
Date: Tue, 08 Dec 2026 13:35:18 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8724533511207255715=="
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
To: linux-bluetooth@vger.kernel.org, soy@txemaleon.com
Subject: RE: [BlueZ] policy: Keep AVRCP until the last A2DP disconnect
In-Reply-To: <179674800936.182670.2319384010175244351@txemaleon.com>
References: <179674800936.182670.2319384010175244351@txemaleon.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8724533511207255715==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236044/

---Test result---

Test Summary:
CheckPatch                    PASS      0.36 seconds
GitLint                       PASS      0.24 seconds
BuildEll                      PASS      17.85 seconds
BluezMake                     PASS      276.99 seconds
CheckSmatch                   PASS      269.75 seconds
bluezmakeextell               PASS      93.33 seconds
TestFunctional                FAIL      1174.91 seconds
IncrementalBuild              PASS      278.97 seconds
ScanBuild                     PASS      1051.47 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts11-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3005

---
Regards,
Linux Bluetooth


--===============8724533511207255715==--
