Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830925;
	b=i6K5hRenRaJJ7NBKmM1A3HolJTq9E6zdYfUEN0Vq7uIezP34+wDrrLiYu/M7Im2vWs73
	 5xxvHfIGEo+VAn2AR/Kqyl94i5j1f1/WEh4TaHaRwWCCB238N8RUFIkuNV2fFl+/xJwJl
	 YcVLzXnJwoA01ddxnXJfb2NItV5Bpq8n/+s1VeBXnH/BY1HUY1F8LwG7HVFcnYSSFfYvp
	 8AT7EUMuISnkdngdchAnvRLre24VSJAzEUFDrWLZjEUPQIoDs1YW3KXF89vy0cwxsXSmK
	 g9sOMcD3PmZdEq2504QfmmSqSyJFrwXo6KdL2gizhx+EzReYlCOvJmjRPK4vHVNop4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830925;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=dZ1uzuJCNUmLRKrHTNfTTe0ToHie4psltshoNzf9+a4=;
	b=z2Kig3JUcIpCsNA8kWHndtgVVCaLgPGEoBeov3q2N/A2ZpAVWqH3r5SoW9HaO6ygm/Gt
	 VQme5ZFUT/JUDNYSskGVL5naJ1GivKGEOq6Avss90f4hQAEIMuq+cPg+rlX25YZrCSS0C
	 IKhJWaBvE1utpULZm1djdYDEGsb7lddXu08dxyKEge889tAUvjC0RWeWx1myKJh7dyxQq
	 zWeOjEKygqegYAcrOLq+rqI1CJsaw8KtgOpBCPKoJ7EZVrbpB518xaDtNFtz+abBrZoS6
	 Y2aT7KA8VJe+tlmmCvdhQHPHB0RKbs3XBp/PVkayegwT25dPZcfnIMawDA+vL5iuR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJISllRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75CA606A683;
	Fri,  1 Jan 2027 19:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJISllRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FFB11F000C4;
	Fri,  1 Jan 2027 19:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830925;
	bh=dZ1uzuJCNUmLRKrHTNfTTe0ToHie4psltshoNzf9+a4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YJISllREvhSviSP6eQAOL+0fU8Eog1CgSKWSjvqaFt8ABvj4qYNx9gAc0Mfx88Nyk
	 X3LXRLeMOTP+CDBDJFvMD3wu9fEPR5bvyuI3TGlVnYdkocFRJul6sLsczqy1m8zB8x
	 QDX4uFWRwQtgmDvgfjPN8cHthYiQihdaRC+3At7Z5ptNU8uPqciNtN5vXFNmc/y8Oo
	 trfqYMnwpvDozW/+iGu6juA0DRPEgJjPfjJp26MO/Zd3hEuRDTAWRAocfD/CsRF/of
	 thpNe27XwELA9jqm51BAkeTaZrFXHbTnJzYn3JOe4JMUYGZ/Dm51g4OqUVTV9WePJi
	 wB6os8Hx9Qr5A==
Message-ID: <b0aa6a19-a4d0-40db-9937-81083dd6f789@kernel.org>
Date: Fri, 1 Jan 2027 20:12:57 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Bluetooth: hci_bcm4377: fix completion ordering issue
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-bluetooth@vger.kernel.org
References: <20270101162702.167482-1-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20270101162702.167482-1-anisse@astier.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 01.01.27 17:27, Anisse Astier wrote:
> Update fields before waking any potential thread that will read them,
> and could (very unlikely) read a stale value.
> 
> This ordering issue was found through review of the surrounding code; I
> did not trigger it in practice.
> 
> Looking a bit more at the history of the code, it evolved before
> submission, and initially the cached values were only for the interrupt
> handler, so ordering had no impact. Then they were also used elsewhere
> in the code to prevent costly MMIO reads, and that introduced a
> potential race.
> 
> Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
> Signed-off-by: Anisse Astier <anisse@astier.eu>
> ---

Reviewed-by: Sven Peter <sven@kernel.org>


Thanks,


Sven


