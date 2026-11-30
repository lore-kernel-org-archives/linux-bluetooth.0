Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008708;
	b=Qwto8SPaLvpWKnXX8DhCUkWX6A2NvCPClpfgR3deQUuYI1UVO8ZRExrASGW353E9zBqG
	 ooci8YGAVXy/ugDRQt4ZxbYBj5DvW5kHklkdj9BmfWRX5pJiy2RPkPu5x1N7fLntxyFTh
	 PmSDmR7dEMX5u7PCN+Y0GKNSdK4eEaGHXOKs4i8y99wp3gFRgtP1rvMnnYXscMp3vCrLb
	 tVqzIDVf0IRKB0Nd1kM3bJcjrB6ntx7eLTR+ljoddhDLGxxa1vOKu795e1fJK7BrQeKRH
	 l7A9rtLcqc/UHJ4aHhEAZh6hOCy1K4XF5hu4H05d/WKR0+aCgk5L36gjbnw5F23UBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E/bZsIOaKlUECGFKFQTxZqU7sGUpQOMmVC9xtTBCtek=;
	b=KQdWK2V1gqc8GsayeSN03ILcnu9jAJ2YK3TU/8+lCnT3w7Be96V+7K/iPRZkYPvs2XXB
	 8ZM9z4OHH0Cj37WqAcXfmzozQMwDlSImeGqjgCu1jzVR+i0xtfniwtONubFBxJtNs4r1P
	 kKRBNelNpRnrinlLsWY5W10R0oEm5Qa9JZAQIqRihkdMm3EERcL0T7hg+hAzaaL9RNOr/
	 b85kUiIHTlueFhxL7egkUpIuzHWQtVqwEdKgi819bpD2VKe9lEGFfmw69C8WrxB4a7pIM
	 LrH/B4YnxPK3JFwMyNu1o3VRDV02JTdkyd0Tu//M1eFbR2muniXdBEkIoAgSZDZlDuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=archive.org;
	spf=pass smtp.mailfrom=archive.org;
	dkim=pass header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=aQdKzhyM;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5CB606A333
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 03:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5CB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=archive.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=archive.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=aQdKzhyM
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso968995c88.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 19:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=archive.org; s=google; t=1796008707; x=1796613507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/bZsIOaKlUECGFKFQTxZqU7sGUpQOMmVC9xtTBCtek=;
        b=aQdKzhyML2bUsRKzXagKcUpLYjzxzFjsBSwIdyB7PpXuFq1VXrvxdO2/N3anzGOTht
         kYPLWBh/alu67kMDCIQODnnG1uba6g83pu7Xn84VOl4OIogoDY8Lt/YjVmumTRGBqSEC
         z7BOXHG39fyN0ZIYeW4NBinJYMtPKho9hFbykQc70sagvFcAmtPVfQe7fdVhCmFLa1ti
         KjLjMFCVIfByfxgnHG1b9Xu7iX+EsFjtr8YN1Xp1eN3ws1XDAJWwiW7vGR92vFL/jJZl
         o9W87sL29Q7fCgIvjOQ/riT1oFumGylCg9llUYuvxJMju+LQyCueG2ijjnglyMrpVuus
         BcaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008707; x=1796613507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E/bZsIOaKlUECGFKFQTxZqU7sGUpQOMmVC9xtTBCtek=;
        b=nPtJb3f/8ZhJA4N68PbhiWurNjT0FEFi+uHQ4FgRD3ySjdr/vpp7CLviaOowqxbP+X
         HdrCQXPw4cxg45kwAoKBgOGVDmPtuY/TUZ/E2GlvtIeV2KIfj0i3qElwcqIa1gIE8QAM
         2bA1f3ectSeRYMix+vEyRmmCrqJccngvj/TIS1Yf2wDZOhx9Tt/i5tcz8YL7kn1z+2t8
         pEX4wR0mKbtBxW2WImGikiUjpaRLR/+s+fRU8zD9lH143ICe5REYCLkbVxEt7iv3DV8L
         JnuSDRLNOUIwQjDO8UW46UmRVqP15iMlGrSpF1YFmruzjCf99vyqA3GZe/JlOxGa/k8F
         UjLQ==
X-Forwarded-Encrypted: i=1; AL+hErFCRN2dgnnOtSJShFmOZnQkR/RPiXoR/RIwb+BL0zLA29WDZKybJTTnz3zCaieax2UETr5Bt7V/ibjmacZSQH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z914QHESmxfxt5jElL42CSWExklzUMwGGY74bdWEnt+yVt5eNe9
	sXoxtfp2e+Qoy3L/pr1TeFR6r+kLu/Q/B92RqHqhF54hlNZ9QXPFLor2bvkJE1joFcA=
X-Gm-Gg: AZFdTZeR6SVHeaslH3Bf7/LC8YtigCiYR0S4SzX7ZFE80AmHrkFHQpAWfpJLgW2KWOO
	OHOWg8bCajz2FrqzqZ5OHsMfkNnVRIquEzTnQ7BAkp7o954MQpKnUrfLvs0dmjNolhiTjE0rKzg
	NXhTVQ4oMg4K+zVs4acjv0+h/xcBtqoUCM6d3KjA85aLwx3trE/sJDsyWHT/Fiy7YfML7wEC4Ab
	oeUoqrpZihZKBixQo1KG+Arn9CkyeVoUIxLkOsB+93e6oBlLisCPq30wZMddmk2/K632cMRwCLL
	df562bTS18iIlgC3xgZdfuKLwBcM9LRqc1PRNsPpqjS6JEAQFsBRWLJMKL6JAJteps0iv6Rn7Wc
	rcPGusX80SLN2m1scGKRjec0oTED5P+67/J4/9HTkO7h5eK/M95zzqIRd4uZH4u6q6UrPC7aSXU
	gt2WtP4BbAhesKtGOJt0mL+X6PrDI7L6PV3FNnG7XXMajjkQIxNbtrJV/6v4s6gRZpHC9/p8flE
	HWv8AprZeiE5TthJTLVyGbQhuMzNwvBCx+kb1TvoLTLsRRleTkOz9NB+ubHMMFPCWvoNs6T0nMQ
	QH402l3k9mK8FVplSRxIjr0h
X-Received: by 2002:a05:701b:4555:20b0:190:8f72:445e with SMTP id a92af1059eb24-1b556877915mr35091178c88.11.1796008707137;
        Sun, 29 Nov 2026 19:18:27 -0800 (PST)
Received: from omarchy ([98.47.114.6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm86058760c88.6.2026.11.29.19.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:18:26 -0800 (PST)
From: Raymond Berger <ray.berger@archive.org>
To: dev@deq.rocks
Cc: Sven Peter <sven@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
Date: Sun, 29 Nov 2026 19:17:50 -0800
Message-ID: <20261130031750.26239-1-ray.berger@archive.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127132501.262651-2-dev@deq.rocks>
References: <20261127132501.262651-1-dev@deq.rocks> <20261127132501.262651-2-dev@deq.rocks>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is my first time replying on the kernel lists, so please do tell
me if I'm doing anything wrong.

Tested on a MacBookAir9,1 (BCM4377) with an out-of-tree re-probe on
resume (linux-t2-patches PR 87 [1]). Without this patch, both resumes
I tried with A2DP audio streaming at suspend hit this bug: the
re-probe registered the controller as hci1, the PCI core logged
"Driver probe function unexpectedly returned 1", and BR/EDR stayed
dead (page timeouts) until reboot. Reloading the driver then oopsed in
bcm4377_enqueue() from hci1's hci_cmd_work, which looks like the stale
registration your commit message describes.

With this patch on top of PR 87, 11 of 11 such resumes worked, with
two different speakers; with the whole v3 series, 3 of 3 did.

[1] https://github.com/t2linux/linux-t2-patches/pull/87

Tested-by: Raymond Berger <ray.berger@archive.org>

I used Claude Opus 5.5 to help run these tests and go through the
logs.
