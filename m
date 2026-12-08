Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746488;
	b=x8kbxJFXeaHrTJHgt4q11YYwyNqRf9T54SqVSLYniKtsa+wkeD5Qdrl5JGX1SLZeLA6U
	 D1+HogQt0nbD0tgCb/7MuR0AynXmn3FYmDQtCdmg2PdJGGlIvYLE34oTEgOoPOn/WmyqI
	 l53b2COY6kmTk3slp7I2wVBAyn6p/TJP+ZKuh0iDlgoGmmbCeDCvLYyTb5X1ufBPG3gV/
	 vm6GHxGyCwuKkOgpyLSvY75n2JEnx0+U9EO34JyyYnuRdJcNXfMSK6LuJWJrCCA1C/PTV
	 3GzSbwxNpDYUfkly9tNMWZYq1z0E4Xc50HeAF+V4/2xpHrHnsEmcHxlmt2FgAVuWtdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
	b=hKj/qLN9BNwU/va49TdKJbCCNYRaOHRnrhzEkDeTyjJlwVXHeN/YgoCFZhr0k130L0/D
	 dsExjq4dRqIDqJ9dCC2205AFoZrhwHmzQgUK6SL6rRpTii5NSmmbMBhdIoicPW/vHu+uV
	 pI8s4tiuQ03cKRhwwapOZ3RlkGAvlgid3u1uBldQ4FHFCRqrLjFEqahjyb60XB1mAFmJU
	 HM4orVekh/K3Lm3ucd860CyAtUqaGHPJqw570cB90mVOI1Lxv5IIhpidtpgmtMFqm+haN
	 jImjJn2ORA1JPbrUttdLIG3oq3+EdD43GLVyt4PI5UiaSrOT+b7LJ/Y2ZURnPMBoduw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW5iKFvP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D380606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D380606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW5iKFvP
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5f67966adso128337b3.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:14:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746487; cv=none;
        d=google.com; s=arc-20260327;
        b=qYRLH30nQrEsMsEJCfUvHz+C7dGK3J9tetGcPjHLaqBUHuI5ilneUuvJg/nShEZDm5
         riWZn5Q6pSGm7pZt3KH5PdfQRj0K5vPHeYc4gN7JOyenP9DySgW3M7eSQgxZyo+bh6V2
         92Z1qSvVRTIXGh4B7I7aFtv/GfaT0k66mmQnjJgDMzhDTTKn04VuxmcPhayWBIUCw8pU
         VXy8frWcAmvOVuY9kWyAyL4gJqgDdrrGK96rJ8ZQ02ZpQuK6PhNRCTc5KZ8jeuMC+U8d
         X6YiRlktQTIyBsQ+vjatuWgO8z7OirmmUx+FrrEZd0vZ5QjKi362A1VL6amihAhVDOTG
         UOjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
        fh=4rle315iOl6bZhIGYPy4kFPYCcIkndtkrgukQoNbc1I=;
        b=aKIskllCPD2DbBxYP2fsRGcyvY1o7/DGoSB/+TahnBCcdlJnfxYX9DqL6Suj56UKNL
         cLrvLx6jROncDnXPyKDKcZ8N1JA72E+PT2adi7B0aeBnQ+1kki4q7EyS/rJRBBV/RULl
         2g9FWjJ3cicnO7UPpbV3Mot1uD4HcctN3MQpm59MaDegvh+gf4fXddcj1Ynmt9ogYo7c
         /ownpvRTrIp6eL17+h8wtr2CdiDqX1RDzCAg1ZACKwI6L/HzVCZVGLYrsu4ZIuL5N12j
         rPZNFzYeGuVKndKzJcyjFtf7qDSUzm3ZT5OxCI2YAgZ4fYEG3LriauajKa+uXgdmTrtY
         ispw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746487; x=1797351287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
        b=KW5iKFvPdKzN4OjQj4JU3Ia1Mcv3L5AD20vTO/Uh35qOWsKAhaJMo/z0kqEJ1+cuTv
         B3odqLntlopj3UScHuWcM5w1+TbwYEnR4RaKS+lv0udGzHEnE0euYDXvt6Sz+FTsWl7I
         c8N213tqRBvmfWCTisiDLQK1RRuaPX2E5TzkONImvredthnNInapzAAHvYCt3sFtJ1GI
         AKPeavgnCJ3m5j3WEOxJxdi5DDYiUkkSX4blg2d8wJVfeyMavh0jadawnJCA+SIpUBpS
         Vy41m6z1QDANYkmj1etY0kUNZxIJJ4ZJ6cIMy+KDbHNE0IONqa4J3i1A7a7+nztVSOqU
         /HUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746487; x=1797351287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
        b=kEDos5HKsWnwif7Ocp/oUyPpbwqxwTaTCKRABkDmK0oEJNWKPtbGpE/avvYqCRD4Om
         zr//c0liKt2Ynsq13amhWbxSxdBuhrtkTC9bFJJZM0q87JJua3yJrmnKmBfj8ypob094
         T2NA939ZvxyqmwPf3+OSYLETW1Yg1YleDs+FBQMkQDVP3B4rtiXX82N8lVplKkw5ITdZ
         4+Me5c7Ns0enkLx+macjert5F95oAaUMsmrOjtzsxa+3aH0OYgj75N0FOD0Azi4i/6xn
         QBSPXIUhPujJzSW6KImrf3IzS7lfTcJISxDUU4zuh2RjWEFiiD5xLZObtAvonTePk+wS
         +HYw==
X-Forwarded-Encrypted: i=1; AL+hErF8tMkOi79Ta+saVDYs3rtqEPqz5qvCQ4nJx41K1c5vXGWugIqOeijeA234sEgZezKLxu80BFS4FKtFvZ4ad1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqsUJKtEU4mJ1X9JEV6n+AidjfGykXO+7IkyJ+nnSUdxHjMvjU
	Cj6jnVMzAajCWAa6m4rC8RXY5OVknrv6DRNE6WSA/avi2Upb2AxwtqPqf12Mu6/YNDTN8Uqh7Rb
	mR/S1zVsF1umabY7wdXKYBLANH7HNrvR3wYdFxtE=
X-Gm-Gg: AZFdTZdZkktm3h/7+ye7IZLckxR+uu7gSuXcCyWEl89iZV5uJ8a6LjgltjST9QA0yAj
	6jEseWeMT/V7c7aoOb/di8kfMjoER1/tybjOU/Z6KSKp6rllBqDij+Sk9g3IdLTJ3+LbPClsJhL
	YQO0DjfCOqGQw5GkGRSyCQinFEIoYIVIRzvL/g6bdTZ7PD/9CBVSEKgS8NF2oGxwQq5P3H7p7Qd
	cIvM0uvIZMk4otset9PQF34vQM15L5QHPTUp5JAdgiMr/+VtCHtuGbnOB44pPjoKCobWhzvNoP5
	GrniG15iv/DzN+b/3tVphV2vxCDPAEv+10Dz8/570cptanejilUgBJ5OlfWjdB12IP57iVPLzHq
	XUandmTsTQ8AbEAy5leHrDdbrYIlE7kEpoFxKarqr4iDbp387IfvLOSTDDoU0y0X0bBskb361lO
	YjN4vLypudkzclcLOsN6ismZ2ZE0XjU9FJHjOhtJKregTOBoH4l+JpYijf6w==
X-Received: by 2002:a05:690c:3688:b0:8b4:dc54:1d37 with SMTP id
 00721157ae682-8b66064063amr67618787b3.19.1796746487300; Tue, 08 Dec 2026
 08:14:47 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208151606.62341-1-enderaoelyther@gmail.com>
In-Reply-To: <20261208151606.62341-1-enderaoelyther@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:14:36 -0500
X-Gm-Features: Aa3M54oeDo0PmkUjZIBLTqPg2U7fBhr0xVEgeK0zCUexbg92pdcxQv332tspt_I
Message-ID: <CABBYNZL4qvtvKar58cCW-R4FbR+uf-6pc2pQ61XqxHTMoACV8g@mail.gmail.com>
Subject: Re: [PATCH 0/2] Bluetooth: Fix BR/EDR link key PIN length handling
To: Zhao Li <enderaoelyther@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg <johan.hedberg@gmail.com>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zhao,

On Tue, Dec 8, 2026 at 10:17=E2=80=AFAM Zhao Li <enderaoelyther@gmail.com> =
wrote:
>
> Legacy BR/EDR pairing (HCI_LK_COMBINATION) requires a 16-byte PIN to
> qualify for BT_SECURITY_HIGH. Two bugs currently break link_key->pin_len
> tracking.
>
> First, commit c82b6357a546 ("Bluetooth: hci_event: Fix not using key
> encryption size when its known") in v6.15 made hci_conn_key_enc_size()
> return &key->pin_len, overwriting the stored PIN length with the link's
> negotiated encryption key size and reading the PIN length back as a
> cached key size.
>
> Second, commit cb6f3f7ace0e ("Bluetooth: Fix setting
> conn->pending_sec_level value from link key") in v3.19 left the pin_len
> argument to hci_add_link_key() hardcoded to 0 in
> hci_link_key_notify_evt(), losing the PIN length on new pairings and
> zeroing it on HCI_LK_CHANGED_COMBINATION updates.
>
> The series is bisectable. Patch 1 gives struct link_key a dedicated
> enc_size field; applied alone, it fixes the BT_SECURITY_HIGH bypass and
> false key-size downgrade checks while returning 16-byte PIN reconnects
> to their behavior before the key-size aliasing change. Patch 2 restores
> storing and preserving pin_len for legacy combination keys. On trees
> carrying the key-size change above, apply patch 1 first so restored PIN
> lengths are not treated as encryption key sizes.
>
> Zhao Li (2):
>   Bluetooth: Store link key encryption size separately
>   Bluetooth: Fix PIN length stored for BR/EDR link keys
>
>  include/net/bluetooth/hci_core.h |  1 +
>  net/bluetooth/hci_conn.c         |  2 +-
>  net/bluetooth/hci_core.c         | 11 ++++++++---
>  net/bluetooth/hci_event.c        |  3 +--
>  4 files changed, 11 insertions(+), 6 deletions(-)
>
>
> base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> --
> 2.56.1
>

Sashiko flagged a problem with these changes:

https://sashiko.dev/#/patchset/20261208151606.62341-1-enderaoelyther%40gmai=
l.com

--=20
Luiz Augusto von Dentz
