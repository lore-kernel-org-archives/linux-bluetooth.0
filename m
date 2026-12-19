Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.134.29.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678822;
	b=fQ5FyPXLyxxTImq7Cme5ddpI037ZOnsDIYFhS2+bGKKY2i5l1+dkH3QqsF97+8zqbZjH
	 P3wWVg4n5XdKvzmJkL9CB3K9ucjX8GUG1AZa0uK3gXovLiSPOKCNM+lCIivph+gg0kL46
	 BI/yM+QETeSOpIKzTDl8GlzYOsXgGes83X53FOOKv4xjih44qI0MHdEW0P/yOborCjg74
	 VBj3EY9DrBZvjIg+wnHMbOftFsP00SQoOnqa5BBbug6GjZ+6gCi2YQhhX7LfbxR5NDp8x
	 guak0Qwi2in2kf0Ieltxk+ncbbXm17Yu4klCXxSJdJUu9PVm+wEUpfX3gMzQP7GhfgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=NJaFRoWuSqIIzfuUOB91nvcYUK9rWCrgAp2iq2PuxVI=;
	b=vAgO0SrqhFDibTKG/LyLWJ7SjmJRD9jNNiOVPnCrTmlmNUgGZQGpGKnCt+3SE4J9vr/Y
	 3SGkbC1L2sdK391UFdGUP/pLlNrWXpsfUwy7KsWXdWDdtg/GCQVVrWj+QYzMr7s87hgCl
	 mMa+46clXfNSpHuYI/pdn5d8Ih2DsYPzFdFQTp3FM9e+iGPUoMAsUMU7L6Y8CNvqvoAIl
	 KttCqokxW97CV36rtgerN0/PNr1cH0eWUcemjVDo393Tgfag/BsUB0pOTiwU9nM7Yb34/
	 kuNtpkcf025X4EB4Twb9X0ZibiKs5jGwgHJUIOKJWwMc/iy7B4v7rRkeG3YW517tn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigxcpu.org;
	spf=pass smtp.mailfrom=sigxcpu.org;
	dkim=pass header.d=sigxcpu.org header.i=@sigxcpu.org header.a=rsa-sha256 header.s=2024 header.b=v0heQNKG;
	arc=none smtp.remote-ip=24.134.29.49
Received: from honk.sigxcpu.org (honk.sigxcpu.org [24.134.29.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4096E606A332
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 11:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4096E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigxcpu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigxcpu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigxcpu.org header.i=@sigxcpu.org header.a=rsa-sha256 header.s=2024 header.b=v0heQNKG
Received: from localhost (localhost [127.0.0.1])
	by honk.sigxcpu.org (Postfix) with ESMTP id 90408FB04;
	Sat, 19 Dec 2026 12:13:32 +0100 (CET)
Received: from honk.sigxcpu.org ([127.0.0.1])
 by localhost (honk.sigxcpu.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jEzHwAhC7PPv; Sat, 19 Dec 2026 12:13:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sigxcpu.org; s=2024;
	t=1797678810; bh=aqF+wS1RRNIe9qYNFmZaRQL8ek1tSqjC+JZ/DBgNhmg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=v0heQNKGsUbMWghY2TpB01kHWBv/kGpjJW0qWENXcPx/Yi6Yby+KuXhpaOaqMkWNJ
	 Yx6/A2RHeLm43Drbn+5dvmwonyJs4JiOwZZDq4CulXPfXpmfnKfKJKeFLNzdBz752L
	 058hh6IT0YsTybICS+3WaqtHhFMLld3WREH7XlD8a0GbjDnapuq5yxbcwNhvRCtCYg
	 LcTaQn8lTAiifkB9EbcAimdvJGEr7v6jJ42fyyD8SJU7nS/x+iscd02Y1mq+/6oiNV
	 v74uh4oeX4wQvYnq5exb3IL12TtHZw8mNW7ul8JbRSGYGz/vdhzfyvv30hsNfDAkt9
	 eeFYz9ihUAJcQ==
Date: Sat, 19 Dec 2026 12:13:28 +0100
From: Guido =?iso-8859-1?Q?G=FCnther?= <agx@sigxcpu.org>
To: =?iso-8859-1?Q?Asbj=F8rn?= Enge <asbjorn@hanafjedle.net>
Cc: linux-bluetooth@vger.kernel.org, Jan-Michael <jan.brummer@tabos.org>
Subject: Re: [PATCH BlueZ 0/5] avrcp: Cover Art in the target role
Message-ID: <ayZm2EuX9pG2uqG2@quark2.heme.sigxcpu.org>
References: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216133826.4013638-1-asbjorn@hanafjedle.net>

Hi,
On Wed, Dec 16, 2026 at 02:38:21PM +0100, Asbjørn Enge wrote:
> BlueZ implements AVRCP 1.6 Cover Art as a controller (obexd's BIP
> client) but not as a target, so a car or a headset connected to a
> Linux device has no cover for what it plays. This series adds the
> target side:

Isn't there overlap with what

https://lore.kernel.org/all/20261009134924.122040-1-jan.brummer@tabos.org/#t

does (which is at a v4 already)?
Cheers,
-- Guido
  
> 
> - a local player registered with org.bluez.Media1.RegisterPlayer names
>   its cover with mpris:artUrl (a file:// URI to a JPEG);
> - bluetoothd runs a BIP responder (OBEX over L2CAP, ERTM, dynamic PSM)
>   accepting the Cover Art target, serving GetImageProperties, GetImage
>   and GetLinkedThumbnail;
> - the target record gets the Cover Art feature bit and the responder's
>   PSM in its Additional Protocol Descriptor List, and the image handle
>   (attribute 0x08) is returned while the controller is connected to the
>   responder.
> 
> The responder lives in bluetoothd rather than obexd: it has to follow
> the target's players and connections, which obexd does not know about,
> and gobex is built into bluetoothd for it. Image variants are not
> generated; the native image is also served as the thumbnail, so a
> player should give a 200x200 JPEG. A new main.conf option (CoverArt,
> default true) turns the feature off.
> 
> Tested with a Tesla, which shows the cover next to title and artist,
> on a phone running bluetoothd with this series.
> 
> Asbjørn Enge (5):
>   media: Parse mpris:artUrl of local players
>   main.conf: Add CoverArt option to AVRCP section
>   avrcp: Add Cover Art responder
>   avrcp: Add Cover Art support to the target
>   doc/org.bluez.Media: Document mpris:artUrl of players
> 
>  Makefile.plugins                 |   5 +-
>  doc/org.bluez.Media.rst          |   6 +
>  profiles/audio/avrcp-cover-art.c | 675 +++++++++++++++++++++++++++++++
>  profiles/audio/avrcp-cover-art.h |  19 +
>  profiles/audio/avrcp-player.c    |   8 +
>  profiles/audio/avrcp.c           | 132 ++++--
>  profiles/audio/avrcp.h           |   1 +
>  profiles/audio/media.c           |  56 +++
>  profiles/audio/media.h           |   1 +
>  src/btd.h                        |   1 +
>  src/main.c                       |   5 +
>  src/main.conf                    |   5 +
>  12 files changed, 888 insertions(+), 26 deletions(-)
>  create mode 100644 profiles/audio/avrcp-cover-art.c
>  create mode 100644 profiles/audio/avrcp-cover-art.h
> 
> -- 
> 2.53.0
> 
