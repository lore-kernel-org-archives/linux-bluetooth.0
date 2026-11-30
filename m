Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008879;
	b=2AgpV/UqcZKW9yMHuQLVX5WNHPMKHjUDMnJ+xa4Ay0NVEGLoyVM5kgM/8flRj7V64Snw
	 xwCNjOxGAshle41wwPZ1MmkK4jCkAFalyuPPo760KM94n6MSFOJaAz3Ka/dXfw6ewv0hv
	 P1WwtKT2iuwNCOwTBwd0YjQU6yIYdwuk2PaeIpwH0GRT9PxydYLOtkFLXuTBA9N8VVtVD
	 QR9Bp6qtT1wJIIKP87jlkxjVBxyNQFPt6IOKRtARLeLR7q4iM7VWK75IxRaKJI4VHDKo3
	 rlZe8zUcan9MvZicSrtKcmXGYrbtkIEDHiMfumpxddjNbx2O8hgMzHHBg4Fm7X9lE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WzwFFkEdMPZvKvgRLOpMEByhGKaQWI/9wMQ8hTBVaiY=;
	b=iLhJo/82T/zU2s1pRfnnMyT3THRc+7tgSbxWgKBuqpkyBv+W13UzZoAEczOod3lbZeDq
	 AeR2txnmSuF0HnbU9NLqgjI0SoilGwzy0wJlRuZqQo+dAHe4dJ4357pSvwJJYZsrqzABn
	 QuFLdM2bc2cHDIa8jlI5kcMVIqKvZ6FiJtWbsuvy+avWGITBCje/zFV/3l7zWnfmwu4Ny
	 ya//2Yf71tOy5xQx3ISYRscqxnsfhQONI4R6Kgn8EciNPKUpj1iq+GGfqvSnG7k4dF/D/
	 gl0EFqqhd9IuRpn96IC8YcP/iZP9n1UrEpAflqAhlmMBy6HSpQgRy/9B7eDLkwhdyPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=archive.org;
	spf=pass smtp.mailfrom=archive.org;
	dkim=pass header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b="ZC6Mk/3y";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090E8606A327
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 03:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=archive.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=archive.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=archive.org header.i=@archive.org header.a=rsa-sha256 header.s=google header.b=ZC6Mk/3y
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so2921454c88.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 19:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=archive.org; s=google; t=1796008878; x=1796613678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WzwFFkEdMPZvKvgRLOpMEByhGKaQWI/9wMQ8hTBVaiY=;
        b=ZC6Mk/3ymdASUcktfepLKhFa8sProkR6Cezot/3ewToygIaFaAWxU+kYDo67jJOlHK
         pESTLzPVkhjfpbtqu8swgCLmHgcgPddT9eUbtvM0GzK+n0a88B8y8oNjlOcK68VI7bk0
         oG+L/95XXGrl1ecOa1wE0zZdOwuVOsNfEpYhJ1UcC9fiMs5yUHIt+6hMx6ksy/e+kPHD
         aFOnOuEwaazEiHNBDtPCXVi6WaFKGWo1OWWh0iKzG4bVamIPo3jrgkMxxLwlawjnzZCJ
         E5SQm7x7jHpQnfwO0d9ms/I6TITjNuHKZhLOfuGXJ+UtfUsqHOijfhpBCtkX0yQvlPAA
         0pfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008878; x=1796613678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WzwFFkEdMPZvKvgRLOpMEByhGKaQWI/9wMQ8hTBVaiY=;
        b=uAFnUnUqnPTl/tkWxFzmJDwtmueAoM2EMc4gvcyFeXQEiWdfih/6wXvp8DZPRtXIQ3
         NWD0BSNDpGfhKGi8aF55xmldIpi9ssl+wwDad9jT8fVOvxALIU3IjQiFgoDuToGWicTA
         W3v0yytZupZ/eD/vGhCYikW34hLUPFxJ+VvYn5eoQOzEyL2s8rwcLegi5cdJQUTehW5y
         M/SCNjcAxlKCe/HFBVBz4aVnN7imI1hlwSBJmkdASSKOFvVsB9qFL/A+hmn8mUtaSUm8
         dWxXYFv13P17gUGMhQMMFVmyN3uNqns/MYU7VEQEoUd7wz2iA0EGJNop8Yo6pDC6G4cU
         SaeQ==
X-Forwarded-Encrypted: i=1; AL+hErEBeum2/ObqZOH2JhC/UvrqUSGuVp+SNY12SjYT6ITap2I/pfGsya/UUt7oRjR9tIbpgL0BqtSD0qSa5v0PLkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/re5vT++5VjaLBn/o6uImbbd5SH5lDaInv+5Nst2AUsJEbcbqK
	/DO1Y/8K1W9D5rn8cx4/jAHhB9z4FK7Rc7kqxg/X332SgGu28vfz2XDYME9LF/gt+cM=
X-Gm-Gg: AZFdTZcXCsQ0epyESEso1OFI/s+9XQfJouk9KI2LZs0EUJi9m8iPDYcDaY5xyYqxC8D
	BSKRgS0TVSTcYlF4Y4Q/6aRz4TAyv/11zwYxD6iVVvC3NznxaoSVQIdtbuNYAaiP8JIzZOpMx05
	3pDmzZOMnABPxbvH50mSs4VE+/zMqn4MqJMfD4I7J1yPQP8WG5C7gIG0I2Tj0BF3d0ziN/f7VSw
	6eiza+FNeSG4CJWE7pLA3gR/plPfMTYlSh2C2ZiA4AnvyUOClxPg624y2JUL+WhJKb3AK+NuPSj
	dAGkENzrlE4hjscwVLi6wW2Ke5uq/HSpDFTumVkUl1STyvkcL2YWJb3u9zEJ7cQ65lFO5SuNoEB
	lkrUfRgeuwzj0tqhlBEYwqP2AbR/E1BRrNEX2sty0Nv6Zj4I73X0neJmRA1hxEFECYraHUrLZCK
	JzDN/gMf0ApgjBCnsKjOQ/mdDT03LO0mIpPthuFdOvNBx81+qGigvkHC5C9KY/AZ1aShoxyMyGh
	f3ZRoa/IKwsiDTVG2g+PIE9gPCfX40dmerj3RNQzDZe+QPMwvKrb2EiOGieGWsoNrtGkzhR71tR
	dCcQhxbbwwdCE7OjesF0mh71BA==
X-Received: by 2002:a05:693c:8604:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-386b3e6e883mr19027260eec.26.1796008878101;
        Sun, 29 Nov 2026 19:21:18 -0800 (PST)
Received: from omarchy ([98.47.114.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm79385114eec.1.2026.11.29.19.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:21:17 -0800 (PST)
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
Subject: Re: [PATCH v3 2/3] Bluetooth: hci_bcm4377: probe again after a resume through firmware
Date: Sun, 29 Nov 2026 19:20:58 -0800
Message-ID: <20261130032058.26628-1-ray.berger@archive.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127132501.262651-3-dev@deq.rocks>
References: <20261127132501.262651-1-dev@deq.rocks> <20261127132501.262651-3-dev@deq.rocks>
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

Tested on a MacBookAir9,1 on 7.2.15, with your "wifi: brcmfmac: reload
the firmware after a missing D3 ACK" (as carried in linux-t2-patches
PR 80 [1]) for Wi-Fi, not your brcmfmac S3 series. Bluetooth came back
after S3: 4 of 4 resumes on AC, 8 of 8 on battery (45 s to 15 min) and
3 of 3 with audio streaming, plus the 8 short ones in my 3/3 reply.
Most of these runs had 3/3 applied too; 3 of the battery resumes had
only 1/3 and 2/3. One other resume failed, but not because of this
patch; see below.

One observation: the re-probe's function reset lands at nearly the
same moment as brcmfmac's firmware reload on the Wi-Fi function. In 59
of 65 logged resumes the two were within 50 ms (mostly with PR 87's
re-probe; with this patch, 8 of 8 at 13-27 ms). Once, with PR 87, the
Wi-Fi firmware crashed 2 s after the overlapping reset ("Firmware has
halted or crashed") and Wi-Fi stayed down until reboot. I now unbind
Bluetooth before suspend and bind it again once Wi-Fi is back, from
userspace, so the re-probe path isn't used; that has given 0 failures
in over 140 resumes. I can't prove the overlap caused the firmware
crash, but it may matter for the brcmfmac series too.

The failed resume, with all three of your patches, was the only one I
started with a bare "rtcwake -m mem" instead of systemctl suspend.
While suspending, before entering S3, the root port logged a DPC
containment event (status 0x1f01) and both functions "AER: can't
recover". On resume brcmfmac's reload read 0xffffffff and failed
(-19), then the re-probe failed reading the OTP (-2). The machine hung
on the next suspend. I've seen the same DPC/AER pair once before
(August, 7.1.8, in-tree drivers), so I don't think the re-probe caused
it.

[1] https://github.com/t2linux/linux-t2-patches/pull/80

Tested-by: Raymond Berger <ray.berger@archive.org>

I used Claude Opus 5.5 to help run these tests and go through the
logs.
