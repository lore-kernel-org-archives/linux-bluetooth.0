Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988022;
	b=sr90nRgunW284HeDQXNkraKFXeSIGbn3IK4STpkga+A90z3M6NNGLGUKPjOWR5/xu3k8
	 J5frDNW9lE2FhvVOQ19DHQzUILf6ABvkXSVf+UsSBTMQCzPX69AZT2cCZLQy/qJ0/8deG
	 70icRXNknLNAvk7XHjAfzPkDbTV8Mh38NBBNxz7oyBz5uNPnzXy4KuPc8uvyUF/mbbBiU
	 Pdj3tAD7SwBfkpc/GkHQ8/ecM4VCzY0TuYTe9K/YVQanTZ7p+erJy/LUH/3Fi8cXaH1/Y
	 banIl65uZGnR2nVdsEqg67+2uO3PzkQKz0TsFa5iuZoO2i4PZMz+PCgNMsHbwTbAQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988022;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zlG+Y1CSb2MxNn8BL7PjqR1Xgp9ZIC5tElN8a3DD6ZM=;
	b=rZvoOACLhAAv992S8Dz3nzEvhiZPa8YY2Z+h1lLK2AtfpgW5PC+iGzZAw4LagUZ/sGRj
	 S7IAGvPLE1Mf8iARi+2Ds63KO23kKHT8zVV/ii4J0N4v0koIvFB11B8XcUp/EZ/EJjIEO
	 V3L3jc3ID6n2P08tmy6mREjx/OpmXAUJSM6cEPo47R4CiJGS08I2ThzunVVA+tFuyV2ZE
	 wO+FFb0eA4NyCf6KKrk5/wO08tE5CHaLhf5dH3zSNViknZ2nAWHjX3oPs7ettzeN/4q28
	 ZvAbzolTudSmpVK78EsiTw+58F+yxUIPXgQB9Nh1zoIKlBi6IlFrL36ZQxfZeKH7bUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pablogs.dev;
	spf=pass smtp.mailfrom=pablogs.dev;
	dkim=pass header.d=pablogs.dev header.i=@pablogs.dev header.a=rsa-sha256 header.s=protonmail2 header.b="G+/2PAoM";
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4517606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 01:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4517606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pablogs.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pablogs.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pablogs.dev header.i=@pablogs.dev header.a=rsa-sha256 header.s=protonmail2 header.b=G+/2PAoM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pablogs.dev;
	s=protonmail2; t=1797988019; x=1798247219;
	bh=zlG+Y1CSb2MxNn8BL7PjqR1Xgp9ZIC5tElN8a3DD6ZM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=G+/2PAoM0CO8z96iE0NV8l1oFON0Arv/FE5GUY4Men6tPHx76fKQv8UUU0yR3yWOT
	 od7NnOZ7x4ySU+xIGV6PG8MJCg3HBK5+EWw2Nf/lE3ts0o9RGxU+nTeHmltlTEI2+8
	 mn2sKB7PIg6ciDUWqZvD40wgjzSoIwD9vD7e12vDS1D7tZ3tahuVU1d2JdOAeoXwRX
	 lp3dKm0I0mA2IXxhJivLwWF6TXqJQ4OWEat3WPQpvB+/arfmZLbBCWwAXopFnN1O/f
	 HEAQGp89cLLf5qXT3PFdgWvDnTHNZjUMk6skC8TDn6k81PJnz0r/R3294VMND7Pcbn
	 QWAWu9eI+CQ0A==
Date: Wed, 23 Dec 2026 01:06:51 +0000
To: seb.witt@googlemail.com
From: Pablo Gonzalez <pablogs@pablogs.dev>
Cc: luiz.dentz@gmail.com, linux-bluetooth@vger.kernel.org
Subject: Re: [PATCH 1/2] shared/hog: Read the PnP ID before creating the uHID device
Message-ID: <20261223010648.178538-1-pablogs@pablogs.dev>
Feedback-ID: 145909116:user:proton
X-Pm-Message-ID: 746f47e93f24867e470bcabb16b8834cb5b725cc
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Sebastian, Luiz,

On Mon, Nov 30, 2026 at 2:39 PM Luiz Augusto von Dentz wrote:
> Nack, use btd_device.after_services to indicate HoG depends on
> DEVICE_INFORMATION_UUID to be probed first.

I hit the same issue with a Logitech Lift and tried this. after_services
alone is not enough: deviceinfo completes connecting as soon as it
requests the PnP ID, so the HoG dependencies are ready before the PnP ID
is read and the IDs are still 0. With deviceinfo also completing once
the PnP ID is read, fresh pairings get the right IDs.

Sebastian, are you planning a v2? If not, I can send mine and Cc you.

Regards,
Pablo

