Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934694;
	b=tZzqHyuyfJNy3qt0mSPdXaalMwPPG11VY9Z7LPBKoJNxwiLuPrkSwLGonQP2Rd+sTWph
	 U51F2mSdzl85UnoCeC7Pym0KO+UzRPsXYQJv2SQwe8O+Bgs72y+ZH4PuoIZ/485uyjtVo
	 vfNce5edzRnvpu5MZXv1598kNi51Y3Zua7Xs5ZovyrvPA+q5D8GPTmuQlEHt6QTnNqWSq
	 TA2bqVM3uWP8nR8gRzepqrz9NFmNeJttRwDZq9WJ4unoxxrTPY/ZrzpAtGltEH/Na8fga
	 rdPuiRn0NL+sbumUlYAlhoWX9OorM36yGMhG2Ak+fmNainTgAwXe88C4LPfcBZY0VZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=qncbdwkwL2ubrkng/fidcnKpCIdJhgrqj7Gd58WSPDw=;
	b=oJCUtiXXdHeuzAhh41DBhtVLMYNIzgDsxVQs/7UTRK+iWAasjhpnCycXUkH/aAEJ4GRb
	 4o9muGMsXP2leoQ9Z0G0h/q2FgUzAth3GDSq7CpItFTAESRDti9aXStisPqnyvikloBPq
	 +kYhW/UuMxceJhDyZct0Pa/f3QP9ps2JU5j9yVdvZgJNwsklUG5r/0zwD4wE8ze9Ayn+i
	 d2QIKc9w1HRlVPkrJI6TBUcGqFEfVp7oUi1e3dg6baN7B8VtrbBwfoP4AWpPb4s8KZDJW
	 1jANRodNEB9+qR883B1uxs766413yfMve+ckT9XjSd6rwvywMSZDezr6NQuYs2hKvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ea/ShOz3";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07DD606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07DD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ea/ShOz3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso2020295e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 12:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934692; x=1797539492; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qncbdwkwL2ubrkng/fidcnKpCIdJhgrqj7Gd58WSPDw=;
        b=Ea/ShOz3WlCHrArgIvcRIfERm4xSf/lfxQI2y4ks2cDglcIEtKyBdZ7clPqTTKUu9V
         6FFLyc1j/ukFRs5elP1A7ifbkye6COshbigfosJcgYSenP5W7BhTh2lEughOGAqJHN3B
         nHoM8Z0akGt5eUGkJtY1+6JF8TEVqApO9RuUo26ioCB9yLnG+7mrrJaZ7g8sGfAH0XKu
         OPhFLwZJk8Ecj0FZMJyKflv7rgZ1AEXuSUh8TfJw6qjBEvm4bFJk5ECpvKrIRxHfhHep
         avD939PBi3Vlw4dbvvSjXndrS3vOkJm53uDPOBY57zI4pM6wexVfk9A9B+Iau8s2H8nO
         YDwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934692; x=1797539492;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qncbdwkwL2ubrkng/fidcnKpCIdJhgrqj7Gd58WSPDw=;
        b=CkGSPux6tEbWs5RfJCs4swEevQ2ka0GNIYBrr3h+c/73yqyY1V6FA6yOSqPsV/1vba
         v+JdkPnIg73+xjcuE2fWeTHr0r1amKZhFlfwGQkLuKx37+swJWXlaPSpYn/mc0OTTrzQ
         IagKgB+NYYgDUfEVR9RK4xKAop88uDGPudUkkmF8pJ4SSMq3M1xIXGCNu0MPT1gGom2N
         NaZUAACtKf8WuVZAmIPiqh/Zo3y2eRg6oftVnLEnxfUpQF8MXUcY4NWr4yLNL5avyV7r
         Mu6ko1C1YAywbNrcjg/Wy3bTuSGufuESWEZGORdm/v1jxvmgYq4ineTWv0h1xoITRY5w
         DErw==
X-Forwarded-Encrypted: i=1; AL+hErG6Teu+cVGlxPN0qqD7lLOe2bDuSwQKlRItQKtjOoyIE9z7Yf92019gE0n0oSqLJMl+Kv01e1p2smyDNYDjwf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nodf0gmBtk5V7bbUqs8bI49bWAGYxd2mevTdu5KIlW21Yma+1
	w2XsVeb5wlqEWsSLtDggMExWlwF3UMhJ5Acso0bt4fNqCihbmhvyczqLwXJ5yY2pM9A=
X-Gm-Gg: AZFdTZd/Uzt9KbX5SnhxOv+z2LsLc65UF22HXrqOJ7E0qrB/ag3+OjMC6hs5Kf/zpsn
	Nx4jtfKhDosElaL9IBm038HBnSVBes39yzKe7avmV7N6elnq6RakP70rnPAHKrtL08OwMYhSY/L
	32NXzemsWgW0QZUSLuFXS/Es6xRXTG/S1gdojaFS0vrGIEPwpXV5oERjPKqGPxBioTb59eEqYBT
	58VyPQE5VLxw4IP90GQJtFqdSJZHwN1WUtauK3H4/6ShyWgxTJov6iG3B+ieOOZrxQZy7dsPevs
	r6MPPr47SAmUb8nlvmIlGyn1Uic6mbqyRdCVuiBFyrBrt2h47zW9TyTrdSd0rJ4ncMhz8svddEe
	RAy+T0O5lhZJqKCE/UImBewL90HMirURE1P+kAEe2X3zGwdzkwm3V7Oj3B++Zedx0VJ5c7207tN
	HW2Mi/M3uWTKOQgjRFCB7kPPFzhagJ/9oz69iGM/Eg/L1i7532+ZAgGj9k72Izgq3i5XUhICnlp
	PYfzbPcsVhuaj0B8/1kl+cUQUHYODSUDIb+i3A70Iv+iGE/tnksw+dqH2W9sIsIue6bjHOaYy2W
	trcOmsFwOa8L+fLD5N5OePDfvRlwZrIXP1HVFa9jXUdpf8Xbucgi+OApQIilIU5WHhDDYgpNYrg
	MCUw5c9emvFqS3Ey1XZR9yUE=
X-Received: by 2002:a05:600c:8693:b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bc279abd18mr7486075e9.1.1796934691954;
        Thu, 10 Dec 2026 12:31:31 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28897d95sm4737745e9.9.2026.12.10.12.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:31:31 -0800 (PST)
Message-ID: <82b4b3d1a0654f0443d416ca61d479408db8af98.camel@gmail.com>
Subject: Re: [PATCH RFC v2] Bluetooth: Add a default CE length for LE
 connection parameters
From: Andrea Mastellone <artu72@gmail.com>
To: cochcoder <cochcoder@proton.me>
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	 <luiz.dentz@gmail.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 21:31:29 +0100
In-Reply-To: <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
	 <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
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

Hi Kyle,

Thanks, and sorry: I missed your series because of the different title.
Since Luiz suggested a per-peer MGMT setting and your series covers
connection creation as well, please consider my RFC (v1 and v2)
withdrawn in favour of yours. One proposal is better than two.

A few data points that may help your series:

- Android's hearing aid profile sets a CE length when it connects to an
  ASHA device: min =3D max =3D 0x000c (7.5 ms) for a 20 ms interval, and
  min 0x0006 for 10 ms (MIN_CE_LEN_20MS_CI / MAX_CE_LEN_20MS_CI in
  system/bta/hearing_aid/hearing_aid.cc).

- What I measured on an Intel AX210 with a Nucleus 7 + Nucleus 8 pair,
  both links at 20 ms: with CE length 0 one side often ran at about 25
  packets/s instead of 50. Re-sending the same update with a CE length
  of 3.75 ms placed the two links apart, and both ran at 50/s. When the
  CE length only came with a second update after BlueZ's, the gap
  between the two cost 10-30 packets at every stream start; with the CE
  length already in the first update, that transient went away.

- A case your series might want to consider: today the right processor
  reconnected while a stream was running. Its new link got CE 3.75 ms,
  but the controller placed it on top of the left link, which had been
  running at 20 ms with the same CE length. The left side dropped to
  about 27 packets/s until its parameters were sent again, which moved
  it (a userspace watchdog did that after 3 s). So hints on the joining
  link alone may not be enough. Re-issuing the update for the existing
  link of the set may also be needed, unless that should stay in
  userspace.

I'd be glad to test v5 with the N7 + N8 pair on the AX210 (Fedora,
7.3.8): per-side packet rate with and without hints, the stream-start
transient, and a link rejoining a running stream. Is there a btmgmt
command or another tool to set the hints with v5? If not, I'll write a
small MGMT client for the test.

Thanks,

Andrea

On Thu, 2026-12-10 at 19:28 +0000, cochcoder wrote:
> Hi Andrea,
>=20
> I'm already working on the same CE-length issue and have a related
> kernel series:
> https://lore.kernel.org/linux-bluetooth/20261210190935.259218-1-cochcoder=
@proton.me/
> I've CC'd you on v5.
>=20
> On my earlier version, Luiz suggested treating CE length as a
> connection
> parameter configured through MGMT rather than an L2CAP socket option.
> So=20
> I've implemented a per-peer MGMT command, keeping the existing Load
> Connection Parameters wire format unchanged. Although I'm not sure=20
> whether adapter-wide defaults should also exist.
> https://lore.kernel.org/linux-bluetooth/CABBYNZKVKddYsJMgwE6sXXjFw3fwT1FA=
0Z0wZLBTwiEgk_QL5g@mail.gmail.com/
>=20
> For your second question, my current series supplies the hints during
> both
> legacy and extended connection creation, as well as the three
> existing-link
> update paths you cover. v5 of the patch also waits for the matching
> update
> completion and preserves the hints across connection parameter
> cleanup.
>=20
> For the BlueZ side, the new MGMT command still needs userspace
> integration.=20
> I made a earlier BlueZ patch that uses the old socket interface and
> needs=20
> adapting to this new method.=20
> https://github.com/bluez/bluez/pull/2964
>=20
> I'd be more than happy if you'd be willing to review/test my patches
> or=20
> even combining the two together.=20
>=20
> Thanks,=20
> Kyle
>=20
>=20
>=20
> On Thursday, December 10th, 2026 at 6:11 AM, Andrea Mastellone via B4
> Relay <devnull+artu72.gmail.com@kernel.org> wrote:
>=20
> > From: Andrea Mastellone <artu72@gmail.com>
> >=20
> > The host always sends Minimum_CE_Length and Maximum_CE_Length 0
> > when it
> > sets LE connection parameters on an existing connection: in
> > hci_le_conn_update_sync() (parameters set through mgmt, e.g. by
> > bluetoothd), in le_conn_update_sync() (L2CAP Connection Parameter
> > Update
> > Requests from the peripheral) and in the reply to an LE Remote
> > Connection
> > Parameter Request (the Link Layer procedure).
> >=20
> > With several connections at the same interval, a CE length of 0 can
> > let
> > the controller place their connection events on top of each other,
> > and
> > then it serves each link only every other event. This happens with
> > an
> > Intel AX210 streaming ASHA to the two devices of a binaural hearing
> > aid
> > set (Cochlear Nucleus 7 and Nucleus 8): both links run at 20 ms
> > with one
> > audio packet per event, and after the update with CE length 0 one
> > side
> > gets about 25 packets per second instead of 50, so its audio breaks
> > up.
> > Sending the same update with a CE length of 3.75 ms (0x0006),
> > enough for
> > one packet exchange, makes the controller keep the events apart,
> > and
> > both sides run at 50 packets per second. Android's hearing aid
> > profile
> > sets a CE length too: 7.5 ms (0x000c) as both minimum and maximum
> > for a
> > 20 ms interval.
> >=20
> > Doing this from user space means sending a second update over a raw
> > HCI
> > socket after the one from bluetoothd. Between the two, at every
> > stream
> > start, one side ran at half rate with about 200 ms of TX latency
> > and
> > lost 10 to 30 packets.
> >=20
> > Add le_conn_min_ce_len and le_conn_max_ce_len to the default system
> > configuration (types 0x0025 and 0x0026, in units of 0.625 ms,
> > default 0,
> > which keeps the current behaviour) and use them in these three
> > places.
> > The two values are set separately, so read each once and never send
> > a
> > maximum below the minimum.
> >=20
> > Signed-off-by: Andrea Mastellone <artu72@gmail.com>
> > ---
> > This is an RFC because I am not sure about the interface. The
> > problem
> > and the measurements are in the commit message; the btmon captures
> > and
> > the user space workaround are at
> > https://github.com/artu72/asha-binaural-linux
> >=20
> > Questions:
> >=20
> > 1. Is the default system configuration the right place? It applies
> > to
> > =C2=A0=C2=A0 every LE connection of the adapter, while only some links =
need
> > it
> > =C2=A0=C2=A0 (here the two links of an ASHA set). A per-device value wo=
uld
> > need
> > =C2=A0=C2=A0 new fields in Load Connection Parameters. The CE length is=
 only
> > a
> > =C2=A0=C2=A0 hint for the controller, so a global default looked accept=
able,
> > and
> > =C2=A0=C2=A0 the default of 0 keeps the current behaviour.
> >=20
> > 2. Should the same values also be used when the connection is
> > created
> > =C2=A0=C2=A0 (hci_le_create_conn_sync(), set_ext_conn_params())? This v=
ersion
> > =C2=A0=C2=A0 covers the three places where the host sets parameters on =
an
> > =C2=A0=C2=A0 existing connection.
> >=20
> > 3. The new types also need to be documented in doc/mgmt-api.txt,
> > and
> > =C2=A0=C2=A0 bluetoothd needs main.conf options to set them. I can send=
 the
> > BlueZ
> > =C2=A0=C2=A0 side if the kernel side is acceptable.
> >=20
> > Testing: the same change as a module parameter (one value used as
> > minimum and maximum, in hci_le_conn_update_sync() and
> > le_conn_update_sync()) has been running on 7.3.7 and 7.3.8 with an
> > AX210 and a Nucleus 7 + Nucleus 8 pair since 6 December. After each
> > stream start there is a single update that already has CE length
> > 3.75 ms, and both links run at 50 packets per second. This version
> > is
> > compile-tested (W=3D1) on bluetooth-next. The Link Layer reply path
> > is
> > not exercised by these devices: they use L2CAP Connection Parameter
> > Update Requests.
> > ---
> > Changes in v2:
> > - Split the value into a minimum (0x0025) and a maximum (0x0026),
> > like
> > =C2=A0 the other min/max pairs in the default system configuration.
> > - Read each value once (READ_ONCE/WRITE_ONCE) and never send a
> > maximum
> > =C2=A0 below the minimum.
> > - Also use the values in the reply to LE Remote Connection
> > Parameter
> > =C2=A0 Request, and fix the commit message, which attributed peripheral
> > =C2=A0 requests in general to le_conn_update_sync().
> > - Mention Android's CE length for hearing aids (7.5 ms at 20 ms).
> > - Link to v1:
> > https://lore.kernel.org/r/20261208-le-conn-ce-len-v1-1-33e3cf037ced@gma=
il.com
> > ---
> > =C2=A0include/net/bluetooth/hci_core.h |=C2=A0 4 ++++
> > =C2=A0net/bluetooth/hci_conn.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 17 +++++++++++++++--
> > =C2=A0net/bluetooth/hci_core.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 2 ++
> > =C2=A0net/bluetooth/hci_event.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 |=C2=A0 3 +--
> > =C2=A0net/bluetooth/hci_sync.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 3 +--
> > =C2=A0net/bluetooth/mgmt_config.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 14 ++=
++++++++++++
> > =C2=A06 files changed, 37 insertions(+), 6 deletions(-)
> >=20
> > diff --git a/include/net/bluetooth/hci_core.h
> > b/include/net/bluetooth/hci_core.h
> > index a5a759e8f257..e1e4309d5e64 100644
> > --- a/include/net/bluetooth/hci_core.h
> > +++ b/include/net/bluetooth/hci_core.h
> > @@ -417,6 +417,8 @@ struct hci_dev {
> > =C2=A0=09__u16=09=09le_conn_max_interval;
> > =C2=A0=09__u16=09=09le_conn_latency;
> > =C2=A0=09__u16=09=09le_supv_timeout;
> > +=09__u16=09=09le_conn_min_ce_len;
> > +=09__u16=09=09le_conn_max_ce_len;
> > =C2=A0=09__u16=09=09le_min_rate_interval;
> > =C2=A0=09__u16=09=09le_def_tx_len;
> > =C2=A0=09__u16=09=09le_def_tx_time;
> > @@ -2682,6 +2684,8 @@ void mgmt_conn_subrate_notify(struct hci_dev
> > *hdev, struct hci_conn *conn,
> > =C2=A0=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u8 status);
> >=20
> > =C2=A0int hci_abort_conn(struct hci_conn *conn, u8 reason);
> > +void hci_le_conn_ce_len(struct hci_dev *hdev, __le16 *min_ce_len,
> > +=09=09=09__le16 *max_ce_len);
> > =C2=A0void hci_le_conn_update(struct hci_conn *conn, u16 min, u16 max,
> > u16 latency,
> > =C2=A0=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u16 to_multiplier);
> >=20
> > diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
> > index efeeb78585c4..6cfeec532f4c 100644
> > --- a/net/bluetooth/hci_conn.c
> > +++ b/net/bluetooth/hci_conn.c
> > @@ -501,6 +501,20 @@ bool hci_setup_sync(struct hci_conn *conn,
> > __u16 handle)
> > =C2=A0=09return hci_setup_sync_conn(conn, handle);
> > =C2=A0}
> >=20
> > +/* Minimum and maximum CE length for the LE connection parameters
> > sent by the
> > + * host. The two values are set separately through mgmt, so read
> > each once
> > + * and never return a maximum below the minimum.
> > + */
> > +void hci_le_conn_ce_len(struct hci_dev *hdev, __le16 *min_ce_len,
> > +=09=09=09__le16 *max_ce_len)
> > +{
> > +=09u16 min_ce =3D READ_ONCE(hdev->le_conn_min_ce_len);
> > +=09u16 max_ce =3D READ_ONCE(hdev->le_conn_max_ce_len);
> > +
> > +=09*min_ce_len =3D cpu_to_le16(min_ce);
> > +=09*max_ce_len =3D cpu_to_le16(max(min_ce, max_ce));
> > +}
> > +
> > =C2=A0struct le_conn_update_data {
> > =C2=A0=09struct hci_conn *conn;
> > =C2=A0=09u16=09min;
> > @@ -536,8 +550,7 @@ static int le_conn_update_sync(struct hci_dev
> > *hdev, void *data)
> > =C2=A0=09cp.conn_interval_max=09=3D cpu_to_le16(d->max);
> > =C2=A0=09cp.conn_latency=09=09=3D cpu_to_le16(d->latency);
> > =C2=A0=09cp.supervision_timeout=09=3D cpu_to_le16(d->to_multiplier);
> > -=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
> > -=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
> > +=09hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
> > =C2=A0=09timeout=09=09=09=3D conn->conn_timeout;
> >=20
> > =C2=A0=09hci_dev_unlock(hdev);
> > diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
> > index 024960e9af66..be0caf570849 100644
> > --- a/net/bluetooth/hci_core.c
> > +++ b/net/bluetooth/hci_core.c
> > @@ -2639,6 +2639,8 @@ struct hci_dev *hci_alloc_dev_priv(int
> > sizeof_priv)
> > =C2=A0=09hdev->le_conn_max_interval =3D 0x0028;
> > =C2=A0=09hdev->le_conn_latency =3D 0x0000;
> > =C2=A0=09hdev->le_supv_timeout =3D 0x002a;
> > +=09hdev->le_conn_min_ce_len =3D 0x0000;
> > +=09hdev->le_conn_max_ce_len =3D 0x0000;
> > =C2=A0=09hdev->le_def_tx_len =3D 0x001b;
> > =C2=A0=09hdev->le_def_tx_time =3D 0x0148;
> > =C2=A0=09hdev->le_max_tx_len =3D 0x001b;
> > diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> > index 98070f5e8285..9060334f3c31 100644
> > --- a/net/bluetooth/hci_event.c
> > +++ b/net/bluetooth/hci_event.c
> > @@ -7671,8 +7671,7 @@ static void
> > hci_le_remote_conn_param_req_evt(struct hci_dev *hdev, void *data,
> > =C2=A0=09cp.interval_max =3D ev->interval_max;
> > =C2=A0=09cp.latency =3D ev->latency;
> > =C2=A0=09cp.timeout =3D ev->timeout;
> > -=09cp.min_ce_len =3D 0;
> > -=09cp.max_ce_len =3D 0;
> > +=09hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
> >=20
> > =C2=A0=09hci_send_cmd(hdev, HCI_OP_LE_CONN_PARAM_REQ_REPLY,
> > sizeof(cp), &cp);
> >=20
> > diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> > index ece4d8e44713..8e0e07e86c72 100644
> > --- a/net/bluetooth/hci_sync.c
> > +++ b/net/bluetooth/hci_sync.c
> > @@ -8205,8 +8205,7 @@ int hci_le_conn_update_sync(struct hci_dev
> > *hdev, struct hci_conn *conn,
> > =C2=A0=09cp.conn_interval_max=09=3D cpu_to_le16(params-
> > >conn_max_interval);
> > =C2=A0=09cp.conn_latency=09=09=3D cpu_to_le16(params-
> > >conn_latency);
> > =C2=A0=09cp.supervision_timeout=09=3D cpu_to_le16(params-
> > >supervision_timeout);
> > -=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
> > -=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
> > +=09hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
> >=20
> > =C2=A0=09return __hci_cmd_sync_status(hdev, HCI_OP_LE_CONN_UPDATE,
> > =C2=A0=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0 sizeof(cp), &cp,
> > HCI_CMD_TIMEOUT);
> > diff --git a/net/bluetooth/mgmt_config.c
> > b/net/bluetooth/mgmt_config.c
> > index ccba61f94977..fae9df18b577 100644
> > --- a/net/bluetooth/mgmt_config.c
> > +++ b/net/bluetooth/mgmt_config.c
> > @@ -95,6 +95,8 @@ int read_def_system_config(struct sock *sk,
> > struct hci_dev *hdev, void *data,
> > =C2=A0=09=09HDEV_PARAM_U8(hdt_def_format);
> > =C2=A0=09=09HDEV_PARAM_U16(hdt_def_rates);
> > =C2=A0=09=09HDEV_PARAM_U8(eks_oppt);
> > +=09=09HDEV_PARAM_U16(le_conn_min_ce_len);
> > +=09=09HDEV_PARAM_U16(le_conn_max_ce_len);
> > =C2=A0=09} __packed rp =3D {
> > =C2=A0=09=09TLV_SET_U16(0x0000, def_page_scan_type),
> > =C2=A0=09=09TLV_SET_U16(0x0001, def_page_scan_int),
> > @@ -133,6 +135,8 @@ int read_def_system_config(struct sock *sk,
> > struct hci_dev *hdev, void *data,
> > =C2=A0=09=09TLV_SET_U8(0x0022, hdt_def_format),
> > =C2=A0=09=09TLV_SET_U16(0x0023, hdt_def_rates),
> > =C2=A0=09=09TLV_SET_U8(0x0024, eks_oppt),
> > +=09=09TLV_SET_U16(0x0025, le_conn_min_ce_len),
> > +=09=09TLV_SET_U16(0x0026, le_conn_max_ce_len),
> > =C2=A0=09};
> >=20
> > =C2=A0=09bt_dev_dbg(hdev, "sock %p", sk);
> > @@ -241,6 +245,8 @@ int set_def_system_config(struct sock *sk,
> > struct hci_dev *hdev, void *data,
> > =C2=A0=09=09case 0x001d:
> > =C2=A0=09=09case 0x001e:
> > =C2=A0=09=09case 0x0023:
> > +=09=09case 0x0025:
> > +=09=09case 0x0026:
> > =C2=A0=09=09=09exp_type_len =3D sizeof(u16);
> > =C2=A0=09=09=09break;
> > =C2=A0=09=09case 0x001f:
> > @@ -444,6 +450,14 @@ int set_def_system_config(struct sock *sk,
> > struct hci_dev *hdev, void *data,
> > =C2=A0=09=09case 0x0024:
> > =C2=A0=09=09=09hdev->eks_oppt =3D !!TLV_GET_U8(buffer);
> > =C2=A0=09=09=09break;
> > +=09=09case 0x0025:
> > +=09=09=09WRITE_ONCE(hdev->le_conn_min_ce_len,
> > +=09=09=09=09=C2=A0=C2=A0 TLV_GET_LE16(buffer));
> > +=09=09=09break;
> > +=09=09case 0x0026:
> > +=09=09=09WRITE_ONCE(hdev->le_conn_max_ce_len,
> > +=09=09=09=09=C2=A0=C2=A0 TLV_GET_LE16(buffer));
> > +=09=09=09break;
> > =C2=A0=09=09default:
> > =C2=A0=09=09=09bt_dev_warn(hdev, "unsupported parameter
> > %u", type);
> > =C2=A0=09=09=09break;
> >=20
> > ---
> > base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> > change-id: 20261208-le-conn-ce-len-958daa49ed99
> >=20
> > Best regards,
> > --
> > Andrea Mastellone <artu72@gmail.com>
> >=20
> >=20
> >=20
