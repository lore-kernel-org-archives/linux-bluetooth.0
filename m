Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797356993;
	b=ld0HdEd6fNxANCjTazmtLSIX4yUWTbojHO3bDihl1o5PpZ9UCTZu3LpvbaYa/qbgsLOt
	 ETE6ikDX5fcv75ejxEjKgYWE+qWefghn3l6VhkI0nuJizPLfDv5j6UGslAFDAoilKfffc
	 ypvEmBv5pGOhri/NoxyUPoWLVSdZE2ytbNilOmItKXUByq10CspHBDqIZVqUcUEqgHguk
	 Vx2imt7J6garPFXWXEY1eb9D5LFtWumdy4zrHIjA7oEyK3svLn+/JcDS7E10JrWC5zTJ5
	 j3a40lFOwmzdapTHru4oEyldBbJCw0VCZlv/rzsbtw7v0VVh/biAVAlWlinlvE56GMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
	b=a6HFKDFjjLD6ahVaCyy3+G0cCwqVCoXvfKBPYniuHd4j2u0l7DM6CbGJYAq5sNUd69+k
	 YTxs45SKqBETaSiWQ5SqAhxxejp9f6AMRoW7HXu+s5DRNTkFADDVkBMnTMY8X7BBoqj03
	 z5WbPdfssxkkkjny7D20SHxI5EIs9kXvyPu6KIRlqkam0Gyo3keuZTwTr2+sm9ZHsn431
	 7Tp1vvGutFND2GAIHlTrLVFI1xCuIq2ZX+zIz9gHSLPavdNgDKheOGUrk+30zdhTeKBJk
	 kpp2XAMSjxxYWOxQbriCtBCwFnhp7B3YKybvRvIKVFWYT/PHETBHFXSi0UJAtqc4q8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wd1rGvZ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BB9606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 17:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wd1rGvZ2
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1081844d50.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 09:49:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797356992; cv=none;
        d=google.com; s=arc-20260327;
        b=XkJiXA3ArQQxZU7TsKzLBqfBl8zMp97zwc66Jvns58gcA31AjjhbtGlkIoljIqA+uC
         W6qf4++dZPUWqNt4DLqkEV6pesMjLN5gNF/Ft/JqxGDepL4wy+UwKiOlBhwJ0poBO6n1
         QUkOJ27pVxEDBn/FOQHaYN9ngXFTC4If5rgUUPNcWnBjXX3UMLK2g/vAYmLdW/825Q2F
         ERkQK+BL2mdc4BsuARzO0qeI9YjBa45dMqRup4qefSFyH9iA7u0vBpLNu0N2vsWTpUt6
         euttbOOQMrhskXo0PrhLNaMKsgATTEhAu7Aa2aGAcYea/mFMGVcaXwOxUZ3Agmb1nLBR
         /7ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
        fh=e3bhwLYmOFRHuOvDXW8nPyfwYvCN33dsOhF2aQCQpGw=;
        b=M88sLD4OUTcBXU9m1OgT2wsnkHvi2djew8z2yBXdMRcRi1/8sJ4NHOeGl7ZppEKLEo
         NTEMU8E0vjrZowLplmrbAe7j7HHrUIj2RYoBLH4ejC+bZjEu6yEk3SsbkUM/lq3+WPR4
         pSlNtdXO05yCSQjV30lrN+oSivafWsW5LiKE/fmXRdiJPyjM6o8BSlBoS49KDMefvw0Q
         DznZAeMumQ3INwW553p33nJuxHVVglwoG7VyqOrhPNNyHvcMeQ1sl2hDMAT+LZSLaOlE
         IT77obXPEG+AhGcWLGDT4/yn+ff061hH8XwNfq/f81ANby9p2FJoyyyu/vfr+V1BlYZl
         MUFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797356992; x=1797961792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
        b=wd1rGvZ2NWKRFHQjGRsT71rMR4p73QlI633UMvUsAQ1Usp19Y3Wl6KF2ThX2C/Cw19
         9cXvLEAUe9d1jUSZ+wEDOUIgK8vyiO6exT9vF4YDfvd6nKxW6tmSULT723Bdzg3w+zYf
         DP2bhdnqUNIJzbSkJnbc8NhAGwlAOxagRZcadTc+ABBCLlNSzKb2epi7CweyDFH529Dt
         iT0L4tieDCIsgxoHriuvk74Yl4WVKJ162aSa/ZW+C4iIA2yxtu5/KJWddJO7jZ3y2n8b
         trcbsh41bKrGQV1eQvJhW1F0h4b055Vo5LbrW7u81OWUcJTnyCFkfoHPVjF5NS1t0Zh2
         G4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356992; x=1797961792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f6tc4BnGc1dp2Dd6AfDKmM3ASuekOTuuxJXOt5WugxI=;
        b=xTdWaXc05PPPXb5uUMOhU/77rvTRSzIl2J9afcbFRfkBHGx/wht21Gq88gsKHzG2LI
         rT5kx9JEVRnDyK1DnXbrW1s1WRyo9oif7fQ86gTYosFapjKRJd37iJgbHNVRkEey1/6l
         1mJ/Na6UAFFNYeecEp0z6Tb71d5Uy6rx7j+JvgFU3xm6vgluLJNu/Q8OVxgiEZuE/l4g
         hNc2YLQI/BlMo9UlOsDzz75jpWNTHL4NOWS3hDMfi4YVv74CCbiPJcearGumL5oe4akR
         b6YauMyNuS8FLzXLhB6Jl7BCT7bsJrFgrQ0beTT62QtsIvpb7kPuCqMKwBryAjj6vL/j
         CSdQ==
X-Forwarded-Encrypted: i=1; AL+hErEE2l3/nEdbKcm1sc9MQRvxoaOqd8x5t/JxSYIe3UDXJLiSFRbW9KorObj2BQEdj6scutx+pWyQCbggsXzZ6eE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpJhKJsb3zdHfUjpbwR8ahTo5GiMYwvseMWp/o9uQu780s47u6
	EL9r/BRxBsUI/RL60r9nWqUiqDkkOvUZHPwA2nHdVIV7aOshp8oRur8LJGDEMWzj1EJ/TcO9ozJ
	oaSJMYvByK2UcR9Hf2dMRiNSgyzhq3vI=
X-Gm-Gg: AZFdTZet1SE4eB9aXsOzE2d3qz53qZOAy5TU7nVfz47fK7CDyv25hZif0kG62QN9DlS
	fr15CyON3JHCLAnopBw9NN0datqAMHmJA06mkrwYaUQRpU/vyba1T4ncB/w6/XRmw/ScKiWXSIh
	0+XKwHzTMmHVt3OWgE5rFRoktm6HN3WkmAed5zKfcOzHTxNDRJrmHFM38nMPjTKEWpPp1yup36A
	1Z84axkwTSkwJgRJiqGmh5WM6yo2r8sCrPMgZJNBwUT597u/DDdAkXJmjK2HcWkI7vu5WQ9t1vf
	gj3DFTh2Ad7v95D0txU15VSmTpya2Rv9D+6KxNWBso1qnNqv+76wXCfjOH7JalzBVkzK2kA9M+u
	e/IXawlMt55vXYObbrvTKC3x1Yw+CMVyVkiQFm5RXGi09l/GgKhzUIu6Etvxs0RI2gmq7KyyuMM
	WfRxSPPl2L3UMB8DrkndcV5L+thTUrFO/VicAsK5kOH5yXQNtHY37wJNi34q0=
X-Received: by 2002:a05:690e:1c08:b0:67c:1383:1d68 with SMTP id
 956f58d0204a3-6809440afecmr1236579d50.76.1797356991666; Tue, 15 Dec 2026
 09:49:51 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211145535.4008466-1-lee@kernel.org>
In-Reply-To: <20261211145535.4008466-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 15 Dec 2026 12:49:40 -0500
X-Gm-Features: Aa3M54rWzBGn2YHCUo1XfRcnO-RTqHGR8SP1B-x9GB-0mFqSF9Fp_DrfwxgF60I
Message-ID: <CABBYNZ+r6gZTfhwMq2-vnwVMJy2RUwnQp0L=TJj49bQMaFTT-g@mail.gmail.com>
Subject: Re: [PATCH 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Gustavo F. Padovan" <gustavo@padovan.org>, 
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>, 
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>, Jakub Pawlowski <jpawlowski@google.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, linux-bluetooth@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, Masatake YAMATO <yamato@redhat.com>, 
	Maxim Krasnyansky <maxk@qualcomm.com>, Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Fri, Dec 11, 2026 at 9:55=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This second Bluetooth batch fixes nine locking, connection-lifetime,
> L2CAP flow-control, and SMP key-list serialisation bugs.
>
> Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
> Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
> Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
> Cc: Jakub Pawlowski <jpawlowski@google.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: linux-bluetooth@vger.kernel.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Masatake YAMATO <yamato@redhat.com>
> Cc: Maxim Krasnyansky <maxk@qualcomm.com>
> Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
>
> Lee Jones (9):
>   Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
>     connect()
>   Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
>   Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
>   Bluetooth: hci_conn: Acquire connection reference when reusing
>     scanning conn
>   Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
>     devices
>   Bluetooth: Cache parent socket inode for bt_seq_show()
>   Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
>   Bluetooth: SMP: Serialise identity_resolving_keys writers with
>     irks_lock
>   Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock
>
>  include/net/bluetooth/bluetooth.h |  1 +
>  include/net/bluetooth/hci_core.h  |  7 +++
>  include/net/bluetooth/l2cap.h     |  2 +
>  net/bluetooth/af_bluetooth.c      |  4 +-
>  net/bluetooth/hci_conn.c          |  3 +-
>  net/bluetooth/hci_core.c          | 92 +++++++++++++++++++++++++++++--
>  net/bluetooth/hci_debugfs.c       |  5 +-
>  net/bluetooth/hci_event.c         | 18 ++++--
>  net/bluetooth/hci_sync.c          | 21 +++++--
>  net/bluetooth/l2cap_core.c        |  6 ++
>  net/bluetooth/l2cap_sock.c        |  5 +-
>  net/bluetooth/smp.c               | 52 +++++++++--------
>  12 files changed, 174 insertions(+), 42 deletions(-)
>
> --
> 2.56.1.987.g2ec0ab4260-goog

Sashiko flagged quite a few problems with these changes:

https://sashiko.dev/#/patchset/20261211145535.4008466-1-lee%40kernel.org

--=20
Luiz Augusto von Dentz
