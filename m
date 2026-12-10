Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796940866;
	b=JTmK5SzWVi9w42aqodi4BlsLRq5/mP9v+lmHydYJxFgKH+DOvCUXzg4fcabGN2VhZELF
	 6duMAKj1uEgqw3HIeWLqaeaN8fa6UM9zx1rT67LCHI5Zv/QEKxdPjf4fNUrxyOjehI7uv
	 Z/g8TbIBq6Z1p4iGK0tlOKdLedC0qWB2YZ8WQl4PQsnQ1zpEU/lZZF3sVMGWC4Z+IAe+K
	 +sDASBWwtIE53Ues3AaPOwOn5eJ0hHtCMlft+nLnON3FwPnKb6bY/92BVdbhrCecTTfAO
	 2kIp4ojdezJxAfZzWdryzFVJkIO6mlRpXX2MWptWVakKf4pSWLxxNtT0PlK2bOzilRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
	b=xAsUt42TgT9CTXjdAoXs6XqnaqtR2Ah3Dh3TRsWCBSrEYgnFJJZI889FkrXUpNj12KWj
	 yQB50dQHsaL0bfQrh1aZKsjbXLOMHYVoPefohYHXmHbKXBd7R2B9iPrPdPrtjYlU2gRfY
	 FvmigwcrUDSYSYO/V4ZBHFaytcpULGsXwbWlC1SpNra/OPrbPHWr9nzylLf/e6qCwK8Gz
	 EJQga2sXrMTY7Hoir0CVh3RjNdhSrExDs/MRGw/DZ/egTwUFsvPPr24ND27UHOvwTZThE
	 2bw74KgRazFhgdIIbI+hjY2M1kE0v0uupiTAzsASFdS9AavWe75UHNE69t+20veGE6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBppRqlk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139CA606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 22:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBppRqlk
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4f4095a7aso614287b3.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 14:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796940865; cv=none;
        d=google.com; s=arc-20260327;
        b=i/5NsIX+kTAshZoC9a3xLKBMIoIN0lCH3a7+SilXTEocINgNS2gudBc4AVI8KvAega
         Mv40JxwdHnuXR572yEQu+vIta3gtbHmkKWglqZ6wDIhgz4fixr64Nq1Crvm4QfDHNInQ
         2h+n+wMG6/MyOhyATyScKelWacLRjDQ7G3uU78H2cqIGapNX71khM8a148STir2DHeTJ
         AVbnfQXEQzagRpNnVDD+3w7cdYC/CS6OJffdg037uyJ9PDPX3mYNYVvY7AqDIZmHf2o9
         w1y2iSFXkzvMO/a2iPr4hICiEuR/hCJa1TneS5jirFCyBFqAWeV+yITBnLqo7eEYnrJx
         q9EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
        fh=YKb7NUsEfEZlib0cEgMx4mLK8cL0jLkchSWg9wpqrng=;
        b=CFH69HDjiDCMVTKmoNzwWlvNgYOSJAbr4eOOgDQB0Nrfxefjrq91tceg/BDS13vLHf
         uzEPf/i+7IhM4Xf+Bwmaitm076I/coCQ0ARPTPZDyg8xyri7HQlZhN0soXM2HtNJ/DFx
         T3Ggf2Hr/3ISLzFDniSfw17QgIzwZR9Hwus1tOCYXKsSTztL+BhC0HMFgiyME3BvB1oG
         XNyiY1PQfL1utoeI16a9OEf24D4TuPyTQKS2HcS2lfzwjD5ype8d+bMmr2CPeRyQzGLk
         ZnU+88ASp1tgHmU+f/35GqOvULz0fAWWfs8chXOHgeQks7Mbe5u+ssz3YoiGLY+VAKpC
         WzoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796940865; x=1797545665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
        b=lBppRqlk3JMIhRHSNtFhDoUzfxBszRnS/D6uHWKApYAE+9hlaIZ+evqpyPOjrSIj6N
         s63fK/qbBe7XeTe8hd0nHuFINeomjeBgpFpHZtPJFdCUVYU8GxzpLljQi0Y+6SM5SGDi
         oHs0+RI15bTc7OV+PkjBxU1lLYXl1vdEcanPtqrshzwiBMTrjlZXXajEzukWc91NdhNf
         aHqPb7uc6z6lPuR7SQcpdb3iTPoeevlJxAHjdWjjdiRplLCHwhZrEAT+UZqPK4GJCJ1K
         WPEFg/n+qtKxELxFi8xVSZ2fvyWUt0XtF9itb+w6RRWqBUSClEhl7FVcg6GiCUYmCO2J
         UiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940865; x=1797545665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QlOYCGeVf8ZWmJp8B1eTLy7Mtj2NFu2haDprncFcKoU=;
        b=sga4rJxLUJuNEviStaWinYukD5DeyzXgcz8yg78W4ZHSa7UG2TzDU58dgD21+rz1id
         XIOeYMrZRljrOMlnTPuL15OqIN7ar5p5Yb3U6O9TmvhA6loy2OhAYhGgkmVt8j2WvmZy
         M+Q4mKx4ettowHuhqZ7gxSopDpvtX9pPWuwp4mTIg9XbVOho1ewC65mVYIAuvBqKNGXJ
         XiGIFycRCnUX3M616C0jAul/bWBpO7jyFFkQsTukwOzytvIwcW77kbCMuMHM2/wGH6Yn
         NuJIkNcJRr9GtUZvDpxd3I2GBpuAewJLnB7lN47tt/gWcG0VoLDm5pokYUvKkTLn8q68
         mV2g==
X-Gm-Message-State: APuU4Z9C95qDfsYJFjk2O3ABktJhFtOCTEocUs1BNRbeYFQkhP3oxtWz
	N5jlgl+M6W+vbDTq87YK83JJSipV/XyJFV8cunU7RUi3mWvGikJxjgGh8Y+G8kzMTplzXGkZwOw
	IPp1AxXU9oAu/ARAcH29yQ4Q9PLTdlVE=
X-Gm-Gg: AZFdTZeGdmc/eGNEN6uF8lttPHx4U6D0b5mnEYSjg0oZK8ivOPoXqcciuBuilrz4yrM
	kKBRqLqCEp/XO2Pw4STrdYGhOQE0iCjdZaBwQpeEqqB+xPaOTXh3lWBLiok7D92qEmQ5T7BrGNc
	LqWCLrWAlMMl9x2SOwBr1jcrAyWwoPxVONZj6nvrcT6Fhx/mE9802UVrCAlzRa4/veofYyjqVHw
	eJRw6DNjoxiinYe20YxAOv/7EqTgprefEIfjDJyNtjAQWfbBnskC2OVUvHjVDqSfEcPwpvEaxvr
	nzhmSrj11RvoY6znnOagtqhm0n26wN5EruJHv9++MSCU6smF8zdxMwIp1ShPPX72U8anDbOnW14
	fSdoGcWVqbXL51U6GNpLtWR+6yczbNwi12DMmBEW3ITOrGLr25LYJHFPrc1QBAhPNuGaHjYsG2+
	isjQEuw8vADugtL4YZPgd903YKnehr9UtXTG/siAGsE7MmzUDOayF8COGsU1s=
X-Received: by 2002:a05:690c:38b:b0:8b4:c8c5:6b11 with SMTP id
 00721157ae682-8b75ead1be9mr4319327b3.36.1796940865144; Thu, 10 Dec 2026
 14:14:25 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210215230.929887-1-cochcoder@proton.me>
In-Reply-To: <20261210215230.929887-1-cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 17:14:13 -0500
X-Gm-Features: Aa3M54o_-O1JkQgA2u7FyqJlD2q9zkIu9owyTQH-QrxXFZ5fe3fKbzU9H0gKOuQ
Message-ID: <CABBYNZ+bJHLCgiVzNomSR2m0tO95HQ22KHu1kpv1MnhQ1NoW6w@mail.gmail.com>
Subject: Re: [RFC PATCH v6 0/2] Bluetooth: Load LE connection event length hints
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, 
	linux-kernel@vger.kernel.org, artu72@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Thu, Dec 10, 2026 at 4:53=E2=80=AFPM Kyle Pepper <cochcoder@proton.me> w=
rote:
>
> This RFC lets userspace load per-peer LE connection event length hints
> before the first central connection or parameter update. Loading a hint
> does not schedule an extra HCI update or report that the controller has
> changed its schedule. Userspace can load or clear a hint while connected;
> the next ordinary command that carries the hint will use the new value.
>
> Andrea measured two Cochlear processors on an Intel AX210 at a 20 ms
> interval. With zero hints, one link often delivered about 25 packets/s
> instead of 50. A 3.75 ms hint on both links brought both to 50 packets/s
> in that setup. Applying it only in a second update cost 10=E2=80=9330 pac=
kets at
> stream start. When a processor rejoined a running stream, the joining
> hint alone did not prevent overlap. Reapplying the existing link's
> parameters from userspace restored its rate.
>
> For ASHA, Andrea estimates that one encrypted audio exchange takes about
> 1.7=E2=80=932.0 ms at LE 1M or about 1 ms at LE 2M, given his packet size=
 and
> link conditions. That gives userspace a starting point when choosing a
> hint from the interval, PHY, packet size, set size and expected retries.
> Android's 7.5 ms hint for a 20 ms interval is another example. Neither
> value is a kernel default or a guaranteed controller reservation.
>
> To address Luiz's portability concern, the interface exposes the hint
> without choosing it or retrying links in the kernel. Compare per-handle
> Number Of Completed Packets over steady playback, then check startup and
> rejoin separately. Completed packets can reveal a sustained throughput
> drop; they do not directly show the controller's event placement or
> when sound reaches the listener. Reapplying parameters to an existing
> member remains a separate userspace policy decision.

It is not only a portability concern; users may have other devices
connected alongside ASHA headsets, so we can't just assume a fixed
topology. This is probably why no other profile has attempted to use
CE Length and why ISO channels were invented=E2=80=94to have proper QoS
settings and synchronization with CIG. Now after a second look I think
the 'proper' way to handle this (apart from switching to LE Audio)
would be to set priority and affinity for the links. Priority is
normally a vendor specific command (some firmware handles this
internally with profiles like A2DP, but that requires intercepting the
traffic). Link affinity probably doesn't exist outside of CIG which is
where CE Length likely comes into play to force events not to collide.
Therefore, I think we will need A2DP like priority to make the CE
Length stick. Otherwise, we avoid collisions within the ASHA set but
when combined with other devices (or a scan) it may still be
deprioritized, causing audio hiccups.

> Changes since the sent v5:
> - Make Load a store operation, and use it in existing HCI commands.
> - Keep peer parameter replies on the ordinary HCI command queue and
>   leave existing asynchronous HCI request matching unchanged.
> - Match stored hints by identity, echo the MGMT address, and keep the
>   hint separate from ordinary timing and auto-connect configuration.
> - Handle opcode-zero credit-only events independently of completion.
>   This correction is also applicable without the MGMT change.
>
> Bluetooth W=3D1 subsystem builds pass with LE enabled and disabled.
> Source-based GCC and Clang ASan/UBSan fixtures pass 24 checks each, with
> five expected failures among 20 checks for the base credit handlers. This=
 RFC
> has not been run on vhci or hearing hardware. The earlier BlueZ CE
> RFC is separate; it does not validate the revised Load semantics.
>
> Previous v5 cover (Message-ID from the sender; archive not found at
> preparation time):
> https://lore.kernel.org/linux-bluetooth/20261210190849.254178-1-cochcoder=
@proton.me/
>
> Codex prepared the revised implementation, review text and tests from
> the v6 re-review and the supplied maintainer discussion. The earlier
> CE source design also received assistance from gpt-6.1-sol.
>
> AI assistance: gpt-6.2-sol
>
> base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
>


--=20
Luiz Augusto von Dentz
