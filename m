Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937750;
	b=ksnydhsOkTS3Q+PSDgmO450ApJ5icmqZHGJTlwjcRaWLdIEAq0Lp1i4j2F+3kGOBt4hJ
	 lF6DHv+P6xHqbQ1ftd5THo2aTl1sfVEw7rAqx+RyBKpbWWXBPMonuws82295z2V6jpaMM
	 uQEDLakAdMMNlPuVTz2Nlulcu1GLz2hgbea9cvVwEc0Yli1CB/tE99Sbwv4qhArXtY0kZ
	 r1i1iLJFs+JDLvBU/sidnACr4fnmXWJd2YzA2tZKc0WhFQLZG0hMoYDw8TU8hYjhClIku
	 qSpm1jR6lHn6Hdhfowim1BO2JdBU3fPI7CnFDdhySps1NOdsClZNsaQe9Xpky/REuXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=eeBopkY+BfdzpwuHGvtwgU4cMwy2WOh8blJXlPGMMms=;
	b=bWWWjUmPISKoM373htgc96a3tIOrfh8FSNEuVRPM3tzepkejluEcP4wvn8nrc0XiooB+
	 p11VBnsHqvjjFkF+0+NxcgvVAJAqsVMIAMHcCmTXFRattWTY+91NAFoqJnkz+bbnXinsr
	 riPwYhlgF1miUiSMp7HDAv8UPS1sXWQU5GIuiBF3V2vrkxeU24/y4maTgmz0cDpkw/GYU
	 FPlWnCZg9AP3jycI8v5tJe14bnBrTJSf5f99OKoA+C2M87joBJfeUW/XRMFEvazf5Rf1j
	 7qNyWWHiwDxRkYLc/NN2ZmZ7AmxUwZVvnHWh+/hSXmTMz4t3b6cBZqHPOtUQ5Oyt1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xWoqMoE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DC4606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48DC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xWoqMoE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2920eca2so586475e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937749; x=1797542549; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eeBopkY+BfdzpwuHGvtwgU4cMwy2WOh8blJXlPGMMms=;
        b=0xWoqMoERjN6GiS+ZyQtWYqsC+y84BTDPqYrlEl4+BQ+oHx6RuV9yO/REIVzEo1gdu
         1zJSnefunq0Y9RzFds0p9F5l+4cO9lbttaQvTtgSQdNgDcr9P8aLFpWGV0bnZ6oaPEUN
         1uKCbulxUaTeXPqFBgRgj2fn7gilWPgrE8z4v/t8Z+GiUUvFx/5TrrIW6dMb3s02n7jw
         8dqs8UiGqNfmalwG28GZO6T4uw6HqgX17+wGRYqhsznLY4UjKOtyDn0XkkwQYczp24Hp
         71bjyS86ViyZzqndkOdajAGxAhVOEvzslMsm/bNkKXUMloKGfwB+r8zuK0hdyY9WwZOw
         TfAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937749; x=1797542549;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeBopkY+BfdzpwuHGvtwgU4cMwy2WOh8blJXlPGMMms=;
        b=b8AH8RBDbPJL5B9FWXUVqDIc0DJ7/h+TDVuL3bRDb03687RH6jOD6lns5Nv1ucIBD6
         Amd8I1B6pQjoOpwO6am2jSdPDA+tYGSwD2/mC1Uf7kMeiiKfOS1shmAztUFJ176kSQbO
         ECVwE2Pr+NGXohj4PJiWmms12HoxeDvBlOoG5Fy9atLN3T7A1g5XVxlZdo1QKwbaUYbd
         KiHlzFBPQOQHE0WQEmK92WtEFw06qg6p4VY2MWXSKRe/LRB+UmZwfTcywVF4jjQqad5b
         BIYHdisIm3PuPlX7twc8DW/IFcVIzz5zBbvLeqbdTTgOfOwh7xYMpaHrCIOUyOp3sjNB
         5JKA==
X-Forwarded-Encrypted: i=1; AL+hErExymD59HjDuqttddJUdRVBIS437e9C/0n0/D3DbAL+Jv3j6lUnk1sUn+Fups8aoJvAc+D2lBYhTKkMl3krQJ8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8puITRBiFZxHaBwVj20eBtZKwu/RgouB8vgX5oelug3xZYE6fk
	Ubt6y4cSP895r02c6BBuMARNBy9VXu0OJe2TYYSWwuSWQSxSjDWFmUviGmFOUB9+gOw=
X-Gm-Gg: AZFdTZf9qYwahbJVl6rzgiiH7RF8FonqztWfBAHbIJ1cKV63ApB9Pj1y0xXLlsC22Dx
	CfS+PHHtXI+ijZCgf6lzaMhcEyoFqmDKdYzDkoCLmdDvj+LZbkkIyON+hTzQ4Tmm11GB0tq4XNe
	Cw1GNDvqx9Ba1L/++h++19G3hExicL67KWqSpk1wkMHtGfZH0WmKxsXkalQ6JhuCPBTmFhNW4i7
	13C7n3bHqbQRhtYawT/IQxElPs5C/feSFgUGgdsOfOdM9RIznHHBeYy6HEuS3/0tMoj77ia1Sg3
	tteG/mE5hO1CjtZcfYbWqbZfg5zpRKn440p5Zps9tUJgn64rK0FxGbL95Y5m4atkfpPi2f60aMP
	RTIwwlHY4dsIQcjFRbISYwdRqi7izap4pIEpY2uj9Pk2yquCT3v5wR6Lf+M9vYCMbcnOMKt07rS
	iIOxxFM8o6v/BSFInlSggAImhbVKa4l03uLavn658grtaIbfPBRSHbIe3YtMjBZz64djvpnZO0R
	yv017ROoKUAMv0C5ypYJ85qmNO0mrlPYRlG+COMkZ7bpyDvDmh+iVN5YzkH0eBd7uNfWLYqIMJg
	Z2bHcrFtk8RHVMSbfSmatNEqjxmJP8ZWIBjITZ/NEk1Co3TZlnOvmOM/vxD2VynPfGAzcWAZNik
	Tlp6XjJI8fgwfMogzooyjD/E=
X-Received: by 2002:a05:600c:870e:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bc279abd25mr11258475e9.2.1796937748465;
        Thu, 10 Dec 2026 13:22:28 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e59sm842733f8f.15.2026.12.10.13.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:22:28 -0800 (PST)
Message-ID: <a77fac79ebc2f48053d3863699f09d86cc30b9c9.camel@gmail.com>
Subject: Re: [PATCH RFC v2] Bluetooth: Add a default CE length for LE
 connection parameters
From: Andrea Mastellone <artu72@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: cochcoder <cochcoder@proton.me>, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 22:22:27 +0100
In-Reply-To: <CABBYNZJo7F=SzTMs+fpXVsHmwNksHbM8MtvO82wZJNG-VBVGSQ@mail.gmail.com>
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
	 <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
	 <82b4b3d1a0654f0443d416ca61d479408db8af98.camel@gmail.com>
	 <CABBYNZJo7F=SzTMs+fpXVsHmwNksHbM8MtvO82wZJNG-VBVGSQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Luiz,

On Thu, 2026-12-10 at 15:52 -0500, Luiz Augusto von Dentz wrote:
> I'm trying to grasp what setting the CE Length means, but without the
> controller scheduler's picture, I think this will be a trial and
error
> to figure out what works best with one set of devices. Then, someone
> changes either the controller or the device and we are back to square
> one, so we probably need to find some way to measure what would be
the
> optiomal CE_Length given the link conditions.

For ASHA, at least, I don't think it has to be trial and error, because
the traffic per connection event is fixed by the profile:

- Each link carries one audio SDU per 20 ms interval. The 167-byte ACL
  packet goes out as one LL PDU. With MIC and CRC, plus the
  peripheral's reply (empty, or with credits), one exchange takes about
  1.7-2.0 ms on LE 1M and about 1 ms on LE 2M. That is the lower bound
  for a CE length that carries one packet per event. The 3.75 ms I used
  also leaves room for one retransmission on 1M.

- Both links of a binaural set must be served in every interval, so the
  CE lengths of the set should add up to no more than the interval: at
  most 10 ms each for two links at 20 ms. Android's 7.5 ms fits.

So the profile can compute a sensible value from the interval, the PHY,
the data length and the number of links in the set. A per-peer setting
from userspace, as in Kyle's series, allows exactly that. A controller
that ignores the hint is no worse off than with today's 0.

The effect is also measurable from the host. With two links at the same
interval, the per-link rate of Number of Completed Packets shows when
the controller puts their events on top of each other: about 25/s
instead of 50/s here with CE length 0. My userspace tool already uses
that to detect the collision and re-send the update.

When I test Kyle's v5, I can measure 0, 3.75 and 7.5 ms on the AX210.
Kyle's MediaTek controller would give a second data point.

Thanks,

Andrea
