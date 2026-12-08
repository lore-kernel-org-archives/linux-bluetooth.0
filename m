Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727497;
	b=xzUIBy9zj2lEfkKcx5JjdlPAC6e3+e+U7tlTVc7rRSK4JrTtqLXLRtrGjWe1brGv4xMF
	 eax0VisORS3kRTe4XY4t78tV8tVfAXl84WZzu7rtRyrkuFKu8Y6s6nqrJ/SMuOcKFW2KI
	 WpddT4wSesulmppWUL/cYBQrRtIiCnw2KMq5hppT6+3n6uOl99ghhjP2qyYG/50YpNV4V
	 KT3AjF08clayWbcLH19Z4pacAnTwuuHbFdp311w5yy8J0IxvxlXuly/m+b1ZvZ674ZEkI
	 K3e9OtluMjh9aUCB+ON/QQaq464z6bPxcyDRnQJ3rMAyoTou/RErFCHXNMW0rYAmeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727497;
	h=DMARC-Filter:From:X-Lima-ML-UUID:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Otnk3rcarjVBO8g0x5NhSyWZhvZ/5Q8Ne7vOCNlGtbs=;
	b=4OePreRNLFP2mBNisvQT0Cmf5OKqZvKDDSWuDgVu7DMbekET94a4cZKYZ8ZRakwMlf2v
	 Zkeky3RVhtcULzlsdAVyOZRSOnHrM7ySjMjM/dC2jJ3Q8xgKw0O7XWLCU16wwdQlK5HeZ
	 8FgCCHg1aqByxX/KwNk/cv2xuT3EgU4bnq6JJJ7n1vWd6PzTz4wSKpgZxHTU9cur6b2tj
	 ssZvrkC9iG1DD9qdoM/JcLOPPImRb/ZSPESd/ayNFhkm8tU8hnsY51xLdp64NyojIWKoS
	 uPMd0FOVTmHqRLuQpHMVUM1k1acnimhC8U1ZkYSR3a3JURTpsCi02fRH3B2nNfqs0LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=YMj1EMmi;
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DBC606A32D;
	Tue,  8 Dec 2026 10:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DBC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=YMj1EMmi
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: a0149817-e9fc-4212-9e7d-1ac21d1f81b9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796727494;
	bh=Otnk3rcarjVBO8g0x5NhSyWZhvZ/5Q8Ne7vOCNlGtbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YMj1EMmi1uKOvWee31F32r4ejZF4WkrfLeiCePhibL9KfwEVqyAb3KYJiTv+Eg1I1
	 4DTqJaqctHxtVWHwSu575/uWnwsCnFmGMbowWAW7JoHUSNWk91KUUtaQuZHnu5ipJH
	 7MzXQiUsg+zSN25njIe64e+M0Ai1Y0c28B8sQWFHaWKGbbVasFKG6QyW8hfbJFLW36
	 pNLdw5IVDAUo+hFY6ltzul/4TaPApmmOITFdMyNVX1uyX94veE+NBQjkrZBCckKzdI
	 lGQNpvIRB1YKC17ONkZKaheXKyrXE23RtIAw3DftS9gzKhEThl1bYBcYqFujFaCSeC
	 4OaEsui5aAzYg==
To: Raymond Berger <ray.berger@archive.org>
Cc: Sven Peter <sven@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
Date: Tue,  8 Dec 2026 11:58:11 +0100
Message-ID: <20261208105811.129342-1-dev@deq.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130032506.27039-1-ray.berger@archive.org>
References: <20261127132501.262651-1-dev@deq.rocks> <20261127132501.262651-4-dev@deq.rocks> <20261130032506.27039-1-ray.berger@archive.org>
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

Hi Raymond,

thanks for testing and for the review.

On the ASPM error paths: you are right. Every error return between
bcm4377_disable_aspm() and bcm4377_restore_aspm() leaves ASPM off, and
the next probe saves the cleared value. v4 will restore the saved value
on those paths.

On PC8: we are using more patches, Thunderbolt RTD3 and PSR among
them, to reach PC10. This patch only removes the PC3 limit.

On the -110 probes: we do not see them in the T2 Linux community, and
this series was written on a MacBookAir9,1. Which distribution and
kernel are you running? Is the 7.2.15 from your 2/3 reply a
distribution kernel, and does it carry patches on top? 7.2.15 is
fairly old by now, stable is at 7.3.8. Could you retest on a current
kernel?

On the rtcwake resume: rtcwake does not work on T2 Macs.

Thanks,
Andre
