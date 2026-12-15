Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359618;
	b=jfAh4X2ev71CjPzYO3OeHYxJDR3XspKhAXG/DnCKnBBHL6FmzYON2UQU4/eBpciTWRrL
	 DZ7W1hVuFeOGHkwCxBdTMCRBrk4Ab9qGUDWVjaPEG3l674PeSlXCP/H8TZA9Jckf39jTq
	 jfeusreMLa8n/kHMVO54X/rS5D4QPwTtlCI4SGJ2Qg/ef3YkMZ3BLZJiJkXTsd3n6Wn22
	 Cm8n+XIdzHJfLeKNRUENwML/uRoh4+LUXlAI2qhLYs5w/BF+tSfcxGVZkd54vY2xcyEpq
	 epUO8WeQkAS8DZbL2TghbYRVJm4PAmkzkpip/DjeU7p70dmV5DsZHmq08uQiQq6XGhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
	b=ro1aUSNLkLVTcuuZ8n+Oavi3UKYqq+8xrDvHKRHW5jUo3NaJkEx+V7MdzeHubqrdHALB
	 7tznHLzHX8rEYNx4hEDx6mrkyqO5uq5+lFcZNKhZCs2CtLdKm20olEL+fU6ZWoMKPOHtj
	 0mOyWPIUTHLP8i1Lq7hCm0OjD8DRMqS3X97QvjWG5oA5CK/TPC2Hm+rcuhuC75WWul7KW
	 u65sdVRYBYkx9BzqBZpzbx7jr9WJrGqk5yw01VhZhssD1yx8a5Jw0GGltL0tFTgeIKOh4
	 EQvObtjaPe+iJJ37m98/dIXPX8cGNVk6AVzMW3crH9sQtNTfS//CEo4i1kg7l+t61VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6RQNQE0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E61E606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E61E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6RQNQE0
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da62357acso1335445d50.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:33:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797359616; cv=none;
        d=google.com; s=arc-20260327;
        b=PWp71PMH4jpQelin382mvY+s+aMTAXBuAnE5aTkJVi+wuawLNsvUK4+oBSNE6+/UUL
         fX9w0R6l+5NNXGaQorBbG4qS5ug0IahU3VoQP30YDwVQStetM6Ju8r/uyubyZUu7ylB0
         eFnleeNyV1mUBe36pI9L0X8x5w/sQGIGnERyQoHtcW3pvUI1TeK1KwvhQPh53NF1hk61
         ft7AWfwH270rb/UbeMWRrm/xlXh8R2w+rbmEH4W0JiU7xXWsq7FN462+v1rUedrAIOtZ
         PusY03H4jrnMuOioGtlMnFcw9HAc+dcY4tS994dF70Nr8iM+/jPBMgclCiHLRjuUCFsG
         6blg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
        fh=A1yIQTEmjqxV9yFUUdzQt+g4bbwl1qIZvUDHEq8Dj7Q=;
        b=oR+kgD+6Nzc69cGiYAHTmw3qWZvxZIV41VqYlVGwrDE7pQ1VUKBiw7C/NhNiUqdLeb
         u9tGHNVTI6/QwCWevX72Xtw0jmdL0vxhtIyIjXdjgm3nPv7Gjoi7MD9EEpF0d/vIrZC2
         srKp3OH8yejkoMJkmESwFHNIiwJQ/7BC4g06YEfSvObxesBb36h5hsR/jM3eSL4+KTrB
         A6EUwETlpbkge0UycH8blZBq9lLnhzz+2W/JDAt1waDcEIf3Z8kOvzOmaufrwDu20c4/
         x3ncqvnbGXPMJR+ckFg9UDvWGK51CBItiI7p6dAGZVPxgqMm9BC0rEnIXg6c6hKmFEdF
         Y7OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359616; x=1797964416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
        b=T6RQNQE03tihCDwjxgf2rbd2m6NsOpas1TRyhJDSPe9S0D2MRh0Cfl2RlzDrxxhDqQ
         2t9/5BHMT3Hy9xzSW0Uv90fKyBysozl6Esc2+u3NYNN2XEeF6/u5FdE/w0gus7B3YLmL
         +RUWa4RumXsK9xgcgfk/QH7nNc6KNMSnuOM600q6gNsuM1PhiuNOqAuglF/KkZhlYOf6
         B0NEJcjtM5hm5VzByxcUaEIEapEq8Mp6zt/kqwgzO+Cy2NmHCdU2/vxw0mNwRy56Fgz6
         SLAnpgnE5UtRpHonlRX6DLJkJCjCEfBh5r0d6Z1bUX/4boCA8npeUrWFyJQA4pnkA4u2
         KGzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359616; x=1797964416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+LizLy1muvK5D4jFdOG2txr0D7q4uITejqop4vnIIg=;
        b=NisvXvgtCONtz4Sh0ejN9lFHpvYfyM65u2h+fKNISoDTafeH0ZRE9YrCqO5AMjTcas
         cAAu5Vgz6VZu0HgJlC7x21PhUelubNBGEVlH3ij2iGv2xIEh5vyWqNuuKy0+dsib1iWe
         qnGhQU/3AbO9pDljwxzTi1nNYaRssYWe8W//RJf8U5wTtBrOB+8giKelAYx1BKtsbGtd
         ysYJ5drtcAa+VJ8c7FN+wq8c8HG4o6kRbhhJaJnqQ/Caop20o4sLbrp4E8YAj5xjBZ22
         /CpUz1q/3zvE9rd7pI4xF0SeYzXrb5nDjGkkvuGMp7yiRjYJS8hLphaOh/rDzXngtAXA
         I0QQ==
X-Forwarded-Encrypted: i=1; AL+hErErrQK0UUA9mDe4e9YPpUhewb6pCVUh8KyWh79nmYe5ELL7FvdPnubAt5lwPmHwx336HDzDHzshMt7pHB6oPc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKlTU1wIW8ITdGcswoRDJ8nH3L+nKP5LStk2ID4sp0jELs4eIg
	6JgEZMOuYW4uyG97EJPBQ0/Fa6fkOiS1wnGYjy/19ITgtZrtosMSb1syKmx/T+P7RL80kX3zWyL
	M51t8/KWZc9P1HrKg/RuWywovxwrIBuk=
X-Gm-Gg: AZFdTZcfgMREJqzMlq1rl4lf1OZkgwJYQD7CJR9AghMCJZu9SS99MUnjSJMp2ncc+sT
	LtSKCFtGCN1umhlX+v639poonU02650ALcn5GSsxCvewZuVgJjaANHRGQdTgmROhKDp7bpk/MaY
	TmgtFOq/6D0EUOTZGHNiNS65BkSl3DRefNvw3mkKU2Vji1LvCXcBDuQdDOzHjK+sSFAgNESBNpQ
	VF0ZxX2iNPXnIXEe7pe5Jiq0zdZqOe1mseJfQF0E4YsIDf7zqqT1T4w2IG99Nulz/Mc6hwSbziw
	hMKJbMzkbL+mHw0HghS2ZsvgD1BLIMd14wAf0OYGsr+BDd04V7/BDKgv+dCEzxe8KNSLjgjwqto
	zfk/SKXbEW1GRXmAkPI/J+Dcdg10d1Gvip1N8mmJcusqB92zlzXRDkfMm6K1LJvFqRDAy9OyAVs
	FPNx92nYectTOFWemGbaDEkbOmVCw+SZWkRLVS/O8bYv8N1+3PUvlS1qyIrI5TGVn1P9OKylakE
	Sk/4Trw
X-Received: by 2002:a05:690e:118b:b0:67d:ab84:3bc5 with SMTP id
 956f58d0204a3-68093dd443dmr1433550d50.99.1797359616231; Tue, 15 Dec 2026
 10:33:36 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <UhFshYvLy86lUjSIv3-IkBg5cindK-vdX0Tj_j1_bYrt-KpnHS32hDgunkm4eAeiu7ZaO4usW8kFo2LUDlJB9b6chIiju2cPrkOmqDBhA_Y=@protonmail.com>
In-Reply-To: <UhFshYvLy86lUjSIv3-IkBg5cindK-vdX0Tj_j1_bYrt-KpnHS32hDgunkm4eAeiu7ZaO4usW8kFo2LUDlJB9b6chIiju2cPrkOmqDBhA_Y=@protonmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 15 Dec 2026 13:33:24 -0500
X-Gm-Features: Aa3M54psuxshosz2BUIz3clw096cTMKfuQY3vjqfikE7U-FbJC2uz4s3CWgau54
Message-ID: <CABBYNZJ3z_D6if=NSF6LxzFQmws9mLJAaBCHZDVCi5dTU9m7ug@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Set HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN
 for Intel 3168
To: mobrodykares <mobrodykares@protonmail.com>
Cc: "simongomezarango123@gmail.com" <simongomezarango123@gmail.com>, 
	"linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, 
	"marcel@holtmann.org" <marcel@holtmann.org>, "kiran.k@intel.com" <kiran.k@intel.com>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 15, 2026 at 1:29=E2=80=AFPM mobrodykares
<mobrodykares@protonmail.com> wrote:
>
> In reply to:
> https://lore.kernel.org/linux-bluetooth/CABBYNZKsR8ycvJtyGhGGPQ_enNr2pMTh=
-btB8szB+vNd6JX_HA@mail.gmail.com/
>
> Hi Luiz, Simon,
>
> I have the same Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x
> revision 5.0 build 25 week 20 2015) and can add one data point about
> the root cause.
>
> > The transport unit sizes are already 0 here, so commit
> > 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size fo=
r
> > HCI data path") does not help this controller.
>
> On my machine this controller does accept Enhanced Setup Synchronous
> Connection on kernels without 3efdadae3a25, so for me it is a
> regression introduced by that commit rather than a long-standing issue.
>
> Good: 7.3.6, 6.18.65
> Bad:  7.3.7, 7.3.8, 6.18.66, 6.18.67
> (bisected with btrfs snapshots; same headset, same userspace)
>
> btmon, CVSD over HCI data path. The two 59-byte commands are identical
> except for the transport unit size fields:
>
>   7.3.6: ... 02 02 00 00 00 00 10 10 0a 00 80 03 01
>   7.3.8: ... 02 02 00 00 00 00 00 00 0a 00 80 03 01
>
> 7.3.6 (unit size 16):
>   > HCI Event: Command Status (0x0f) plen 4
>         Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>         Status: Success (0x00)
>   > HCI Event: Synchronous Connect Complete (0x2c) plen 17
>         Status: Success (0x00)
>         Link type: eSCO (0x02)
>         Air mode: CVSD (0x02)
>   followed by normal SCO RX/TX traffic
>
> 7.3.8 (unit size 0):
>   > HCI Event: Command Status (0x0f) plen 4
>         Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>         Status: Invalid HCI Command Parameters (0x12)
>   no SCO link, no SCO data
>
> So the Fixes: tag may be better pointed at 3efdadae3a25, which would
> matter for which stable branches pick up the fix. Keeping a unit size
> of 16 for these legacy-ROM controllers might also be an option,
> alongside falling back to the legacy command as the quirk does.
>
> Happy to test a v2 (e.g. the INTEL_ROM_LEGACY_NO_WBS_SUPPORT based
> approach) on this hardware and send a Tested-by. Full btmon captures
> from both kernels are available if useful.

Please check the following changes:

https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.gi=
t/commit/?id=3D8ea8d85924c3b4b173a65c56f4b1d236f251ed25

> Regards,
>
> John



--=20
Luiz Augusto von Dentz
