Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952681;
	b=qEGY7kpNvgHvWVHPu2j2+AfH5r7CCKS7GXhUdHpSrOh2f+I0H0Do+8JK9Ac/CZexiZrg
	 8oNkVH2I6rfGRZAZ6+jE0P7VtwIpwYppeHJi5L9yKBTC/hu31jAfhfaf6F2kdCF7b6DpP
	 G68V0pXMqfKkRVjchb+JkF9f2sbj1VOwejcqgFSQKielW+c3vCsUgTcNFE9SJaa5/PLtI
	 2j6CkRNMFTmEmhTV60yoqGeDKalyDlStHHgOnHkRMqCpXjm7SdI4jDHqBLPU4WwTF3zrO
	 Ink4RxNDQJaHZtykfh3BsqGUjOC+VfHZZyf81vDExDnenQiclLwgkLfJ+mcESZsZjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952681;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=TleOKaJXPQzO1Pj3ps2bc1EEp85+lfuuWAvly5CgzZM=;
	b=jvds8KardwZ5BM1y6vS8TpZBhAUEdMPSvwjzqTXznnPoewY1O4WSOUKfR91ecw3keiRM
	 oySzYpq8I//NIVS+Cv3esvD8ULHrr998uy45zDzPtX/AN/h7QKgMiJeavXBm4pHz/fsR2
	 Srw71L+aydUZ9Y5YFfBU8T8osVHsx/Upi3m/YRLACH7TKqW0Oiwo4BDvQ+UfatAAlx4uH
	 N3UqK7dQj+E24hX1hEo4qltoVDgmdr8U0trYgVx3WnjZzLXzwBxyHTzjuvmDjjl0n1OaZ
	 BPZQpjdKfww2LNxsOHQOyvC1+0FKtS4NJV7xaUdARzooeNksgQxp5epPoyqZI/PbduA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=arunraghavan.net;
	spf=pass smtp.mailfrom=arunraghavan.net;
	dkim=pass header.d=arunraghavan.net header.i=@arunraghavan.net header.a=rsa-sha256 header.s=fm3 header.b="TaL6J/7o";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WMEgiDpH;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E0A606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=arunraghavan.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arunraghavan.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arunraghavan.net header.i=@arunraghavan.net header.a=rsa-sha256 header.s=fm3 header.b=TaL6J/7o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WMEgiDpH
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3ACB71400094
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:31:20 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-07.internal (MEProxy); Thu, 10 Dec 2026 20:31:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	arunraghavan.net; h=cc:cc:content-transfer-encoding:content-type
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm3; t=1796952680; x=1797039080; bh=TleOKaJXPQzO1Pj3ps2bc
	1EEp85+lfuuWAvly5CgzZM=; b=TaL6J/7oh4VLK8X9gsjKAwL4QuJ6crM336BBn
	U3Sybqgd/3nApdst2T20845pAOBhcPbZUjyzpwbkGuKeofakETm2jkgr0LZbV5n5
	FsXx/hOb0B6Fj23QReyP9VBGwzqR45qU/jJEyKfabk9Iy4+Br0HHI2wj09paojH0
	GZchawj2oTsy6h93Je7eDwRCyHEWDYb187UUitXWgNQEzXYLkNwRen0EvqljwQoe
	dX1/YvYE9+V8hXhz9Ky1mPB9Xm14Ow/DUte2oN6rguF4B4WoZsMsfBf0gypfVJ9L
	zyRGnGFuw4ydDC8l6poY0jCAR32X5KF+j1NDy57R0INCH4A5A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796952680; x=
	1797039080; bh=TleOKaJXPQzO1Pj3ps2bc1EEp85+lfuuWAvly5CgzZM=; b=W
	MEgiDpH7Zz4l/00fTEIP4d4tep+T8CwIhxVeHLyWuCoky4Cyd2xD/z+j20Q781cX
	4+QnTGWXrm0OS5437ogqvlWN1EnbU2jNm7eQbv1T0IHmWZCkFjuO41Ozc/lQ/SAR
	Q7OzA3uqpZTXQMJNcb/WDBTRtdQ+whhl9kSX828Y7QPg5FMuoEwJNszXairxyj7k
	dllPBaLIXqCADagbPLkyxSc1khRg7hU2WTzD+pTS44ldvGYXZ29cfFcNJdpQijcm
	tje6joY59NQhs7kSD34oT6tfH5LpJGbS5GscNFWu+kW4zD1txjgobCEhEgBTTeCh
	lHP/EvIa0BiCQBBppb3uA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arunraghavan.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796952680; d=arunraghavan.net;
	mf=PGFydW5AYXJ1bnJhZ2hhdmFuLm5ldD4=;
	rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UDoZmA7fA5zxrFwGY7MUp6ipctOjlaAa1WWnEv5JvqlP9Ep
	FbVFxsxNXy0mGPsN0bVmdJNho+wtRk7ejB7WDY38o/NQcWzf/NvB4SmslpFX3m9H
	7RbxHuNlaWHjHKNXmuxOhtGMRWiRXpfRNUVLfx4WDTDbfyw5ToEU2EiAys9CgHpW
	96vS0sqgfiwVDkZgmm+GK09Eg4xOse9ikyFabB6qk9hM6mNimrfNXUnnqvrIpC2s
	4jR9nX22NK+XlNAX9K1wi3sUID+56+313iXuyz97DHbXq0zBHCJetPzELh49EZUX
	ZvPraTt5xDc1LY6X5NTje/nGei7w8YAf3z3TTOA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ngVNlgrS6Nzw/Vn5GXTpM/G91Ar5ik2oqF2a6E072g4=:ospUsCLv+grzH99X49N3LWSahc/fcPQZcGrcgzSJlJk=;
X-ME-Sender: <xms:Z1Ibaw8WQtrUPF9KwpHPh2OO-6Zb9ZmaXw1DTDof_ckhSOUut5kLPw>
    <xme:Z1IbaziyV4HHOO2J2VVtpDu_koJU166cz74A79IAdXttbDJIRuPszxfSAqXe9gyrh
    4WFfwpFjmqlpTEAahF8vfY3iCR4PV3wv1hQJfeGZDm9YVFT2RGf4LE>
X-ME-Proxy-Cause: dmFkZTF7I2FGsEaoj8fjEE+9ezi83cav65g2Di7/Ds88BnQ+/7EhX/ngFqU3Pb32lx6YHR
    PR/uA9rQYpsgTxY9FZtadxHuKHvQ3YQe/kTNyYxzvgDghx3JRzMX0awMnN4b4avQbrPtWs
    DzgZkBzzjGO1Kgt61oG8B9NvkR1VBB6wTJlyORhvGs6l404TrpgnqJyzkpBQKFR4RmS5lT
    em776HZYiehnGvGEa44ELXuNaqCXcommrGyG6WqjHQplciuA7JQ9uCs27z7e0fvNMiy1r1
    Z5wzkqjdjjqTcVFbFsuTfvIPoEajA/BMgpu4P8cQMPnkjDNrgWtwsgPFJ4MFSb8tQEE8mq
    ngx9YUmJI5vMLZlM7J9yOY6y4rbHxjyEnO14xvzQCuSfwfWTozaOO8VfIMR+tE4Iea3RX/
    CBKX5ErZsS1wCyjEC8dRDeBmJgiARR/59A93+9kBz4sY2GvyfcZ2Kkt8dLgtFdar67OGds
    BuIafRtEHU97HCy7leIPlO65Kj1CRiGiY1sPELRgqpJ8GE86L8vF/OdQzd4dYaGauoQZsK
    Kkqj7Va4Xasfm8yLPsLeIw5po0yOBppqx/D9+8BSjzVJHZXyvX9+nOH+JhtBVGPI/NbXlU
    smpvuLvPqlB1QOCW2Zrx1B1RFErglhhC36kpHTViUI3Qkf2lv/Ga2ksfRw+w
X-ME-Proxy: <xmx:Z1Iba_g9jyI-D55YDWGCyR-5qs-05dS3sH-g10UqbT0E80V0cHZQEg>
    <xmx:Z1Iba9hc6x6iVHSGyONJs1o3hk1lRpmuYU-8GMlruhji5m8PATALYQ>
    <xmx:Z1Iba_JU1rsqe-rks6kQ1h7mxWpqbBXKLxlZ2PVmgYHbRicZH1pcjw>
    <xmx:Z1Iba8Hwp7ks169I4_p45OI3N_s5TPmIeC5Is20L2HLH02vCHuWItg>
    <xmx:aFIba55rxzBTPicPBqf7D7NFk5fIJeJwo2uy7FZccv8ROAzKVl8DmN5l>
Feedback-ID: i42c0435e:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 9B64CB6006E; Thu, 10 Dec 2026 20:31:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ASIAKEowWDnk
Date: Thu, 10 Dec 2026 17:30:59 -0800
From: "Arun Raghavan" <arun@arunraghavan.net>
To: artu72@gmail.com, linux-bluetooth@vger.kernel.org
Cc: "Luiz Augusto von Dentz" <luiz.dentz@gmail.com>,
 "Arun Raghavan" <arun@asymptotic.io>, "Kyle Pepper" <cochcoder@proton.me>
Message-Id: <2697fb1b-9940-445a-8a3e-7eed338785ae@app.fastmail.com>
In-Reply-To: <20261210-asha-endpoint-unregister-v1-1-8245d288c045@gmail.com>
References: <20261210-asha-endpoint-unregister-v1-1-8245d288c045@gmail.com>
Subject: Re: [PATCH BlueZ] asha: Unregister endpoint when removing device
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026, at 9:11 AM, Andrea Mastellone via B4 Relay wrote:
> From: Andrea Mastellone <artu72@gmail.com>
>
> asha_source_device_remove() frees the ASHA device, but the endpoint and
> the transport it registered on D-Bus are only removed by
> asha_source_disconnect(). When the service is removed without a
> disconnect callback, e.g. when a connected device is blocked
> (device_block() calls service_remove() on each service), the D-Bus
> objects stay registered with a pointer to the freed device, and the
> next GetManagedObjects crashes bluetoothd:
>
>   #0  get_side (bluetoothd + 0xdf0cd)
>   #1  append_property
>   #2  append_properties
>   #3  append_interface
>   ...
>   #13 get_objects
>   #14 process_message
>
> Reproduced with a connected Cochlear Nucleus 7:
>
>   bluetoothctl block <address>
>   busctl --system call org.bluez / \
>           org.freedesktop.DBus.ObjectManager GetManagedObjects
>
> Unregister the endpoint and destroy the transport in
> asha_source_device_remove() as well. If the device was disconnected
> first, the endpoint is already gone and this does nothing.
>
> Fixes: c26389c466a0 ("profiles/audio: Add an ASHA plugin")
> Assisted-by: Claude:claude-opus-5-5
> ---
> Found while testing a binaural Cochlear Nucleus 7 + Nucleus 8 pair:
> blocking one of the connected devices crashed bluetoothd at the next
> GetManagedObjects. The same code is in master.
>
> Tested on 5.88 (Fedora 45) with this change: after the block the ASHA
> endpoint and transport of that device are gone, GetManagedObjects
> works, and after unblock and reconnect both are registered again.

Looks good to me, and is in line with what A2DP does.

Reviewed-by: Arun Raghavan <arun@arunraghavan.net>

-- Arun
