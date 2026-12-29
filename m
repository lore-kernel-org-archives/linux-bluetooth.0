Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561209;
	b=MZsAD267ueSup+Z/S4uywUqmECbdHwyhRmC2p/gBMXw/GmwhmFZ0eWh1dGeUb1NmQuUR
	 xnN9DDwLNH8BkuhDw7aAKDfdnKabxIMSAkGWk7ZIz7cVmU6d0WwAsuur9AMYK4qRJRO2m
	 QQVnzldP/dJLj7H/Q1XrdWS03eVIFPP92wP0+HiWq3GQrBWowNmgMYuVgbgja7RgTAX/C
	 bSEffxcBN7w6XKP/Awml1ce0yqh2Q1mJRmfuigKFY1cLZ+H4fpQ/QWSTNaId6JRbVlyUm
	 tuNLlRwTAuUBY43PqjnUjtha+SkpfeRwoUZu5y6wAX2wp6sxWEfPwlEAFlURk9S8s/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fof4jb6RyQ9J8XyJasiuUuaylV041uL13XXUjqPCzTA=;
	b=Ymc8q35CR5W0zDLM1Hm9VvB57WS6TPxODTvIutR9oQsKDy5Z9vfBbHBLpeidpsKum65A
	 gvbsieP7/ohTiKidBWZKLHc63B8WXrwLihrIJW2IXOSWpe1Wa2LLNPzuJjhbbUINCTzQQ
	 JnmnuJkDaVhojTPksd4MjzsjSXkPYaf6qdV0nJcLPeL58Ww9au7qCZn0kaJ7OPKdZzReM
	 kpVWCSlFtys2q+/ditEfcbqbL6P2m+3Kbwi1Mn1Pq7exw7bmTh85b6E/VsG6hzdajPBHL
	 vSebpxTRLqjlc+bJKRW63nGNQQrd41x9wd/MOiZRLHVJ43J3PU6i1Cw8xRvEd3WcpmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+HBLuxK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9873606AE9E
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 16:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9873606AE9E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+HBLuxK
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681f48a0295so4461592d50.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 08:20:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798561208; cv=none;
        d=google.com; s=arc-20260327;
        b=fiZkJvkt2xZ5vz5ivW578EZ0HVVGh4qo/7zshkTIbaqpmSsw49cGnuKLzysUL88nsU
         4rHBqcHbq1oRUmq2iw+zBkvEWfu5qJPPL0KrWC3v24/Ap5Whz4fzdxWfKjcpRwSC+RBB
         Y+8OcXRhQqZQa3oyl6r/pLbEBLW+IHvrlUJNHYUxqHt75/4XEVDY9Gj92dOsH4aoCkG6
         3PtXDsG8WKwzvduVb3CiN3d/tdMgghP3UORk1o8DXIv4ohr6195/77PO+phhOHSXd2ET
         cm1bqdwFEdawjkK5MG5xd3u3ObPr0RXb8gTsmnSzVojT/LmuROqzSAr0ave/Wz6jUy5P
         /SbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fof4jb6RyQ9J8XyJasiuUuaylV041uL13XXUjqPCzTA=;
        fh=PCCZln2OQsyL92uypUBH7PMiJ3gXn1WEXzavkX8BI9g=;
        b=qDdCF9CegXjD51BzgKRxtOD9GrBjWAhJJIolSGif0hZPCtgrVf3eN/SF1Ftb9FwP/5
         n+Lno8p3/5btXVjKeflfUbZ/loI0LYXNEFEXowLACxFz6BR0yU4VGYlxAAO6n/S1jzzF
         fbTbYwpk86eX8jUUl+qJYBw5zgxfte+ije0rd6gOybSuZXO3O0z9UkBMp/DMm0KSf4x0
         K/d2eAHJWUQiL+4YYsBvdi87bKtXV6e3oRI3FdeDrXnAFWjV+b7BJCTh4tagb2gd5xO/
         0mqM+oxejd2f1pmywOLrvDfpPOZam6gZeuXVV5csEY0HYhUpAzMiHwm5STQNjG3GE7Q2
         mMEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561208; x=1799166008; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fof4jb6RyQ9J8XyJasiuUuaylV041uL13XXUjqPCzTA=;
        b=u+HBLuxKKJOlYVET5kTeAWwxe+pU2YJ91Wi3fYr6jbROi0U5IzVWTPeMFRaaNnOln0
         1lpbHOlvp0aevXIPuD3jsf7gn6dIZGFrI4jsd0CpZ0lUugAmsxzm/oG4cK26DltytGL8
         X79NpsxzxfrITr4qdYGWvWSSHHBMIKtuL2qqrFewECPUskOZGkQI0SP1HIMqRolyZlAr
         tZY1MWyvhU+tzLcZgjtrQH40Y3BnEaS6l2ZsC6Z8HDsTYhq1J0l6LHFYuA37KgrMPwQU
         RS1KeU2hsAvDH77lZ+5EI+bUQ/Fyx8udq3ZsMAnkCrNEVNRMdNKIDh1i8g/iUt8Gi1ac
         fBbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561208; x=1799166008;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fof4jb6RyQ9J8XyJasiuUuaylV041uL13XXUjqPCzTA=;
        b=KzWFpw3Kw3mWnmqiry7hfb8n6FFQWWiX72J0gO+GmaK04CAPRnK+mgNipeQCmzaGa6
         ASDd9lMZqE3c8ZkbsoVDCsH064P4UMLtAe+zYrVCVHHs24B7BDucPZbSiM/uEClLsNwA
         OX+yWP0Q5HKN3sfh+hL+uzVqnxK/c64M3fRG3ucF19WxI0TROX6RcSHc8B9wYjpoMCPJ
         Bi5qh58JGN/l38JmmAfSMUcoqrYRd6wKTTxy4hSGGgbH1/0Suy1t5cLJGlDh/1SGdNUN
         Sx3/rYLudm4EpXEhouSvrRPQARz0NC6FFJdovqE3AgkpcWQvUWWFhYFau0Nge/5kUF/c
         w03Q==
X-Gm-Message-State: AB4q+uHcg10uPZHOAoizkqwI4gFJF5/JZorfOLkSes7WRwjrsSky0tay
	s66d/S9N99hwjlbKvzkI5w0FRipzxB2n4Y+WO0H1Hrq2Knaiz9C7HMUO4ESSgeeMRl08+Y4derI
	iH0G3bikRq2GEBiHH8iRAh7gWq78YPMdZ4Ga5
X-Gm-Gg: AZFdTZdAA+JrxuuaE1scZPTvFr6OqlSa0eD3B9M/mNxxH6uGKMq9wV2PVfTs/6DWxu1
	+FDmT6kzJuIOdCz/B5+hHrWeGVj8IWpI24WN0fWKupekePsg2vzAKra0bU/xm5zB5O8n2o8Ut9j
	oq2mhjBCuI/uD2Lcib/u+nw7o4dB9LvqIaoh9S48pZUIO5CrEsJPEQPhuWX3nwHKjy0BgTBxan8
	DBWZo5Owoob9ouLHX6pJ0sleFcvEFPJAUEPGpWYpRgcmbh/ua+EG/895u6NfPqsD8LTnEZLXzop
	SzHilDmprghxl/0SoSswX8e0PFNH6HDq4lSMphPdOEf9dO3Cwwb6DCUYC2F04f9qsrR8rRn8Xse
	iWY9Um/B2nO5pHshZaBoc+doayceGochmS0bhq1jsIYGA449jLiEFHM6vovfwQj6BptzOAA4qah
	8XQtsUP0JXolmOU2HYVaK9W5y3nFZ9c2QX5Z69U2KUYRKWNW+2W6CZDN0wGsiRHwQdV45sEp/+5
	2k9U46WgNM3Byyb76kGfIxUue2Z1Q==
X-Received: by 2002:a05:690e:400c:b0:681:d666:b1e6 with SMTP id
 956f58d0204a3-6820eb27954mr6517498d50.38.1798561207626; Tue, 29 Dec 2026
 08:20:07 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229014256.2668139-1-bluez@jarrah.ca> <010001a2bf7842b5-9a9f6a37-e143-426f-819c-ffd9501332bd-000000@email.amazonses.com>
In-Reply-To: <010001a2bf7842b5-9a9f6a37-e143-426f-819c-ffd9501332bd-000000@email.amazonses.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 29 Dec 2026 11:19:54 -0500
X-Gm-Features: Aa3M54p0jt3z0nwK-ZRCagwBprilwfxkZ5OBn2AMqYGdzIjAoZ2oI2tOHjyf6h8
Message-ID: <CABBYNZ+wp5=1tjO9-EZVbigb5EhRc8a7h1KJT=Wq1ozmQD3a9A@mail.gmail.com>
Subject: Re: [PATCH BlueZ 1/3] shared/gatt-helpers: Handle mixed-length
 characteristic records
To: Jarrah Bloomfield <bluez@jarrah.ca>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jarrah,

On Mon, Dec 28, 2026 at 8:44=E2=80=AFPM Jarrah Bloomfield <bluez@jarrah.ca>=
 wrote:
>
> Some devices answer characteristic discovery with a single Read By Type
> Response that mixes 7-octet (16-bit UUID) and 21-octet (128-bit UUID)
> records under one declared length, against Core Spec Vol 3, Part F,
> 3.4.4.2. The Roland FP-E50 and GO:KEYS BLE-MIDI keyboards do this.
>
> When the payload still divides by the declared length the list is
> sliced every 7 octets: each 128-bit record is cut into bogus 16-bit
> ones, the BLE-MIDI I/O characteristic is never found and the next
> request starts from a handle read out of the middle of a UUID.
>
> A characteristic value attribute always follows its declaration
> (Vol 3, Part G, 3.3.2), so in a well-formed record the value handle is
> the declaration handle + 1, and declaration handles increase. Check the
> list against that. If it fails, walk it record by record and append
> each record as its own result chunk, which the iterator already handles.
> If the list cannot be split either, keep the previous behaviour, so
> devices that work today are not affected.

The value following exactly at +1 handle is not mandatory, though most
stacks typically do it that way. Since we are dealing with completely
broken implementations just following each record and capturing the
handles in a certain order may not be enough.

I think we would need to switch back to discovering only within a
single service range for this to work. Other stacks may have avoided
this problem because they rely on Depth-first search instead of
Breadth-first search which requires fewer round-trips but may mix UUID
sizes more often. The real problem now is how to test if the device
handles Read By Type of different sizes, or perhaps we need a hybrid
strategy to discover characteristics=E2=80=94one that detects the service U=
UID
sizes, so it only do Breadth search as long as their UUID don't
change.

> Link: https://github.com/bluez/bluez/issues/604
> Assisted-by: Claude:claude-opus-5-5
> ---
>  src/shared/gatt-helpers.c | 130 +++++++++++++++++++++++++++++++++++++-
>  1 file changed, 128 insertions(+), 2 deletions(-)
>
> diff --git a/src/shared/gatt-helpers.c b/src/shared/gatt-helpers.c
> index 6d307e8..e4bc882 100644
> --- a/src/shared/gatt-helpers.c
> +++ b/src/shared/gatt-helpers.c
> @@ -1278,6 +1278,116 @@ struct bt_gatt_request *bt_gatt_discover_included=
_services(struct bt_att *att,
>         return bt_gatt_request_ref(op);
>  }
>
> +/*
> + * A Read By Type Response to characteristic discovery must hold records=
 of
> + * one length, 7 octets for a 16-bit UUID or 21 for a 128-bit one (Core =
Spec,
> + * Vol 3, Part F, 3.4.4.2). Some devices (e.g. the Roland BLE-MIDI keybo=
ards
> + * FP-E50 and GO:KEYS) mix both lengths in one response. When the total =
still
> + * divides by the declared length, the list is silently sliced at the wr=
ong
> + * offsets and the 128-bit characteristics come out as bogus 16-bit ones=
.
> + *
> + * A characteristic value attribute always immediately follows its
> + * declaration (Vol 3, Part G, 3.3.2), so in every well-formed record th=
e
> + * value handle is the declaration handle + 1 and declaration handles
> + * increase. chrc_list_uniform() checks a response against that; when it
> + * fails, chrc_list_split() tries to walk the list record by record and
> + * appends each record as its own chunk, which the iterator already hand=
les.
> + */
> +static bool chrc_record_ok(const uint8_t *buf, size_t len, size_t off,
> +                                               size_t rec_len, uint16_t =
prev)
> +{
> +       uint16_t handle, value_handle;
> +
> +       if (off + rec_len > len)
> +               return false;
> +
> +       handle =3D get_le16(buf + off);
> +       value_handle =3D get_le16(buf + off + 3);
> +
> +       return handle > prev && value_handle =3D=3D handle + 1;
> +}
> +
> +static bool chrc_list_uniform(const uint8_t *buf, size_t len,
> +                                                       size_t data_lengt=
h)
> +{
> +       uint16_t prev =3D 0;
> +       size_t off;
> +
> +       if (!len || len % data_length)
> +               return false;
> +
> +       for (off =3D 0; off < len; off +=3D data_length) {
> +               if (!chrc_record_ok(buf, len, off, data_length, prev))
> +                       return false;
> +
> +               prev =3D get_le16(buf + off);
> +       }
> +
> +       return true;
> +}
> +
> +static size_t chrc_next_len(const uint8_t *buf, size_t len, size_t off,
> +                                                               uint16_t =
prev)
> +{
> +       static const size_t lens[] =3D { 7, 21 };
> +       unsigned int i;
> +
> +       for (i =3D 0; i < 2; i++) {
> +               size_t end =3D off + lens[i];
> +               uint16_t handle;
> +
> +               if (!chrc_record_ok(buf, len, off, lens[i], prev))
> +                       continue;
> +
> +               /* The rest must be empty or start with a valid record to=
o */
> +               if (end =3D=3D len)
> +                       return lens[i];
> +
> +               handle =3D get_le16(buf + off);
> +               if (chrc_record_ok(buf, len, end, 7, handle))
> +                       return lens[i];
> +       }
> +
> +       return 0;
> +}
> +
> +static bool chrc_list_split(uint8_t opcode, const uint8_t *buf, size_t l=
en,
> +                               struct bt_gatt_request *op,
> +                               uint16_t *last_handle)
> +{
> +       uint16_t prev =3D 0;
> +       size_t off =3D 0;
> +
> +       /* Check the whole list before appending anything */
> +       while (off < len) {
> +               size_t rec_len =3D chrc_next_len(buf, len, off, prev);
> +
> +               if (!rec_len)
> +                       return false;
> +
> +               prev =3D get_le16(buf + off);
> +               off +=3D rec_len;
> +       }
> +
> +       prev =3D 0;
> +       off =3D 0;
> +
> +       while (off < len) {
> +               size_t rec_len =3D chrc_next_len(buf, len, off, prev);
> +
> +               if (!result_append(opcode, buf + off, rec_len,
> +                                                               rec_len, =
op))
> +                       return false;
> +
> +               prev =3D get_le16(buf + off);
> +               off +=3D rec_len;
> +       }
> +
> +       *last_handle =3D prev;
> +
> +       return true;
> +}
> +
>  static void discover_chrcs_cb(uint8_t opcode, const void *pdu,
>                                         uint16_t length, void *user_data)
>  {
> @@ -1312,8 +1422,22 @@ static void discover_chrcs_cb(uint8_t opcode, cons=
t void *pdu,
>                 goto done;
>         }
>
> -       if ((data_length !=3D 7 && data_length !=3D 21) ||
> -                                       (iov.iov_len % data_length)) {
> +       if (data_length !=3D 7 && data_length !=3D 21) {
> +               success =3D false;
> +               goto done;
> +       }
> +
> +       /*
> +        * A list that is not well formed at the declared length may hold
> +        * records of mixed length; if it splits cleanly, take it that wa=
y.
> +        * Otherwise keep the previous behaviour.
> +        */
> +       if (!chrc_list_uniform(iov.iov_base, iov.iov_len, data_length) &&
> +                       chrc_list_split(opcode, iov.iov_base, iov.iov_len=
, op,
> +                                                       &last_handle))
> +               goto next;
> +
> +       if (iov.iov_len % data_length) {
>                 success =3D false;
>                 goto done;
>         }
> @@ -1328,6 +1452,8 @@ static void discover_chrcs_cb(uint8_t opcode, const=
 void *pdu,
>                 goto done;
>         }
>
> +next:
> +
>         /*
>          * If last handle is lower from previous start handle then it is =
smth
>          * wrong. Let's stop search, otherwise we might enter infinite lo=
op.
> --
> 2.43.0
>
>


--=20
Luiz Augusto von Dentz
