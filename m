Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930926;
	b=eoRRr8sone5zHu3X6+WC13ucADLs66tGzbmFzfjMdXF41UfzGWpX2ZgGxsDBH1v2es0w
	 5GUBG9hVgAaeS4qFW06LMYTb6fSGsz3Kkcs1NRbdHHrog3QqxgLjwIXBDHcVfG0C3PQ+Y
	 J8uz39W/cW6myzS8eM1p8ciZqnosoclRCTvCjQmDTrF80tq7lg5nAzrX1jq4yue9m6kKd
	 2O+gi3zzZXD5tNbG4FpRtsMtu9h3Vlr9GvrSdwfnrdi6ruPjhnPaSBpE8dnMLO5vN3tlY
	 mVIPti/EAyvQqnxAlswR3C/efNekenlIh+5ob7j4ZsGQfk+SNW9Z2igFgkvPlGx4hSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930926;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=MopwVIMV8H3p/AN4Tx9ejy0P6zykynXEgSBR/eGdLWA=;
	b=XURVkVIqY2MvJhHLLGW15VeOUI+EDwMPoY8S/9MsG4uFyfyjGFw7GtsvgHvz/Va9nEuy
	 ITi7kZ1Uz+YuDeq6jb+ynmLrQECH8NJCQeaY1EnJvH72vRPy2R9pe3w/+Bd6jRK2FiAiW
	 khfSJ1hpbeAY7GKH14B/JkC6SSw/Y1tnf9wQaXIzWB4d5/R4AYK59+o31jkDSut/aECCl
	 ufydA7/fM3wSSUz0T1S1mWGjpIRnGJR/mgzxmpnOFYeB8v5cgBnM92O7MNyIuePtFwIqA
	 OqOeM+OP3OaZRC8JATj4tk2lF1ushMz84aNWt26CW4Ldj+HKGKFAxu1yboxwCYvFWxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0986606A329;
	Thu, 10 Dec 2026 19:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0986606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=oojq5idgozbgrfih7roum4qpqa.protonmail2; t=1796930912;
	x=1797190112; bh=MopwVIMV8H3p/AN4Tx9ejy0P6zykynXEgSBR/eGdLWA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=x0aoZrvsG+dmRqlOAwFaX5e8mVMMfrW0pVX77cqUCMc8uKupdgrDQQLqu2Us5zlcu
	 XPt/UIh6at0+44SRXfzz76LRnkKdNGMPJdbBwP4VJJ+o21PuCXnTu9ODNQjY94k0Mx
	 QIqdtcBbXH+rTw59gBp/QTf2uB16BqFMlLes4k13THWWDHbWXqgLrAF8YBCUpv5wMx
	 6tWby1K3kh6wFbR760FrS6X96lmwuw1OufcThCL3z5zWMaOmqH2bKrHMuBahrQ+PXG
	 EQJ21tLUoJ3EC1bhRP0+kIHcqcpAKD9fI8XF04T83EJ4UQTHu0Rgh5qU97XwbBBecr
	 v5TVMBhC0hBfg==
Date: Thu, 10 Dec 2026 19:28:28 +0000
To: artu72@gmail.com
From: cochcoder <cochcoder@proton.me>
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2] Bluetooth: Add a default CE length for LE connection parameters
Message-ID: <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
In-Reply-To: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 5148e883d9b6d87b1ac832dce0e985ae8b9b78fe
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Andrea,

I'm already working on the same CE-length issue and have a related kernel s=
eries:
https://lore.kernel.org/linux-bluetooth/20261210190935.259218-1-cochcoder@p=
roton.me/
I've CC'd you on v5.

On my earlier version, Luiz suggested treating CE length as a connection
parameter configured through MGMT rather than an L2CAP socket option. So=20
I've implemented a per-peer MGMT command, keeping the existing Load
Connection Parameters wire format unchanged. Although I'm not sure=20
whether adapter-wide defaults should also exist.
https://lore.kernel.org/linux-bluetooth/CABBYNZKVKddYsJMgwE6sXXjFw3fwT1FA0Z=
0wZLBTwiEgk_QL5g@mail.gmail.com/

For your second question, my current series supplies the hints during both
legacy and extended connection creation, as well as the three existing-link
update paths you cover. v5 of the patch also waits for the matching update
completion and preserves the hints across connection parameter cleanup.

For the BlueZ side, the new MGMT command still needs userspace integration.=
=20
I made a earlier BlueZ patch that uses the old socket interface and needs=
=20
adapting to this new method.=20
https://github.com/bluez/bluez/pull/2964

I'd be more than happy if you'd be willing to review/test my patches or=20
even combining the two together.=20

Thanks,=20
Kyle



On Thursday, December 10th, 2026 at 6:11 AM, Andrea Mastellone via B4 Relay=
 <devnull+artu72.gmail.com@kernel.org> wrote:

> From: Andrea Mastellone <artu72@gmail.com>
>=20
> The host always sends Minimum_CE_Length and Maximum_CE_Length 0 when it
> sets LE connection parameters on an existing connection: in
> hci_le_conn_update_sync() (parameters set through mgmt, e.g. by
> bluetoothd), in le_conn_update_sync() (L2CAP Connection Parameter Update
> Requests from the peripheral) and in the reply to an LE Remote Connection
> Parameter Request (the Link Layer procedure).
>=20
> With several connections at the same interval, a CE length of 0 can let
> the controller place their connection events on top of each other, and
> then it serves each link only every other event. This happens with an
> Intel AX210 streaming ASHA to the two devices of a binaural hearing aid
> set (Cochlear Nucleus 7 and Nucleus 8): both links run at 20 ms with one
> audio packet per event, and after the update with CE length 0 one side
> gets about 25 packets per second instead of 50, so its audio breaks up.
> Sending the same update with a CE length of 3.75 ms (0x0006), enough for
> one packet exchange, makes the controller keep the events apart, and
> both sides run at 50 packets per second. Android's hearing aid profile
> sets a CE length too: 7.5 ms (0x000c) as both minimum and maximum for a
> 20 ms interval.
>=20
> Doing this from user space means sending a second update over a raw HCI
> socket after the one from bluetoothd. Between the two, at every stream
> start, one side ran at half rate with about 200 ms of TX latency and
> lost 10 to 30 packets.
>=20
> Add le_conn_min_ce_len and le_conn_max_ce_len to the default system
> configuration (types 0x0025 and 0x0026, in units of 0.625 ms, default 0,
> which keeps the current behaviour) and use them in these three places.
> The two values are set separately, so read each once and never send a
> maximum below the minimum.
>=20
> Signed-off-by: Andrea Mastellone <artu72@gmail.com>
> ---
> This is an RFC because I am not sure about the interface. The problem
> and the measurements are in the commit message; the btmon captures and
> the user space workaround are at
> https://github.com/artu72/asha-binaural-linux
>=20
> Questions:
>=20
> 1. Is the default system configuration the right place? It applies to
>    every LE connection of the adapter, while only some links need it
>    (here the two links of an ASHA set). A per-device value would need
>    new fields in Load Connection Parameters. The CE length is only a
>    hint for the controller, so a global default looked acceptable, and
>    the default of 0 keeps the current behaviour.
>=20
> 2. Should the same values also be used when the connection is created
>    (hci_le_create_conn_sync(), set_ext_conn_params())? This version
>    covers the three places where the host sets parameters on an
>    existing connection.
>=20
> 3. The new types also need to be documented in doc/mgmt-api.txt, and
>    bluetoothd needs main.conf options to set them. I can send the BlueZ
>    side if the kernel side is acceptable.
>=20
> Testing: the same change as a module parameter (one value used as
> minimum and maximum, in hci_le_conn_update_sync() and
> le_conn_update_sync()) has been running on 7.3.7 and 7.3.8 with an
> AX210 and a Nucleus 7 + Nucleus 8 pair since 6 December. After each
> stream start there is a single update that already has CE length
> 3.75 ms, and both links run at 50 packets per second. This version is
> compile-tested (W=3D1) on bluetooth-next. The Link Layer reply path is
> not exercised by these devices: they use L2CAP Connection Parameter
> Update Requests.
> ---
> Changes in v2:
> - Split the value into a minimum (0x0025) and a maximum (0x0026), like
>   the other min/max pairs in the default system configuration.
> - Read each value once (READ_ONCE/WRITE_ONCE) and never send a maximum
>   below the minimum.
> - Also use the values in the reply to LE Remote Connection Parameter
>   Request, and fix the commit message, which attributed peripheral
>   requests in general to le_conn_update_sync().
> - Mention Android's CE length for hearing aids (7.5 ms at 20 ms).
> - Link to v1: https://lore.kernel.org/r/20261208-le-conn-ce-len-v1-1-33e3=
cf037ced@gmail.com
> ---
>  include/net/bluetooth/hci_core.h |  4 ++++
>  net/bluetooth/hci_conn.c         | 17 +++++++++++++++--
>  net/bluetooth/hci_core.c         |  2 ++
>  net/bluetooth/hci_event.c        |  3 +--
>  net/bluetooth/hci_sync.c         |  3 +--
>  net/bluetooth/mgmt_config.c      | 14 ++++++++++++++
>  6 files changed, 37 insertions(+), 6 deletions(-)
>=20
> diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci=
_core.h
> index a5a759e8f257..e1e4309d5e64 100644
> --- a/include/net/bluetooth/hci_core.h
> +++ b/include/net/bluetooth/hci_core.h
> @@ -417,6 +417,8 @@ struct hci_dev {
>  =09__u16=09=09le_conn_max_interval;
>  =09__u16=09=09le_conn_latency;
>  =09__u16=09=09le_supv_timeout;
> +=09__u16=09=09le_conn_min_ce_len;
> +=09__u16=09=09le_conn_max_ce_len;
>  =09__u16=09=09le_min_rate_interval;
>  =09__u16=09=09le_def_tx_len;
>  =09__u16=09=09le_def_tx_time;
> @@ -2682,6 +2684,8 @@ void mgmt_conn_subrate_notify(struct hci_dev *hdev,=
 struct hci_conn *conn,
>  =09=09=09      u8 status);
>=20
>  int hci_abort_conn(struct hci_conn *conn, u8 reason);
> +void hci_le_conn_ce_len(struct hci_dev *hdev, __le16 *min_ce_len,
> +=09=09=09__le16 *max_ce_len);
>  void hci_le_conn_update(struct hci_conn *conn, u16 min, u16 max, u16 lat=
ency,
>  =09=09      u16 to_multiplier);
>=20
> diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
> index efeeb78585c4..6cfeec532f4c 100644
> --- a/net/bluetooth/hci_conn.c
> +++ b/net/bluetooth/hci_conn.c
> @@ -501,6 +501,20 @@ bool hci_setup_sync(struct hci_conn *conn, __u16 han=
dle)
>  =09return hci_setup_sync_conn(conn, handle);
>  }
>=20
> +/* Minimum and maximum CE length for the LE connection parameters sent b=
y the
> + * host. The two values are set separately through mgmt, so read each on=
ce
> + * and never return a maximum below the minimum.
> + */
> +void hci_le_conn_ce_len(struct hci_dev *hdev, __le16 *min_ce_len,
> +=09=09=09__le16 *max_ce_len)
> +{
> +=09u16 min_ce =3D READ_ONCE(hdev->le_conn_min_ce_len);
> +=09u16 max_ce =3D READ_ONCE(hdev->le_conn_max_ce_len);
> +
> +=09*min_ce_len =3D cpu_to_le16(min_ce);
> +=09*max_ce_len =3D cpu_to_le16(max(min_ce, max_ce));
> +}
> +
>  struct le_conn_update_data {
>  =09struct hci_conn *conn;
>  =09u16=09min;
> @@ -536,8 +550,7 @@ static int le_conn_update_sync(struct hci_dev *hdev, =
void *data)
>  =09cp.conn_interval_max=09=3D cpu_to_le16(d->max);
>  =09cp.conn_latency=09=09=3D cpu_to_le16(d->latency);
>  =09cp.supervision_timeout=09=3D cpu_to_le16(d->to_multiplier);
> -=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
> -=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
> +=09hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
>  =09timeout=09=09=09=3D conn->conn_timeout;
>=20
>  =09hci_dev_unlock(hdev);
> diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
> index 024960e9af66..be0caf570849 100644
> --- a/net/bluetooth/hci_core.c
> +++ b/net/bluetooth/hci_core.c
> @@ -2639,6 +2639,8 @@ struct hci_dev *hci_alloc_dev_priv(int sizeof_priv)
>  =09hdev->le_conn_max_interval =3D 0x0028;
>  =09hdev->le_conn_latency =3D 0x0000;
>  =09hdev->le_supv_timeout =3D 0x002a;
> +=09hdev->le_conn_min_ce_len =3D 0x0000;
> +=09hdev->le_conn_max_ce_len =3D 0x0000;
>  =09hdev->le_def_tx_len =3D 0x001b;
>  =09hdev->le_def_tx_time =3D 0x0148;
>  =09hdev->le_max_tx_len =3D 0x001b;
> diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> index 98070f5e8285..9060334f3c31 100644
> --- a/net/bluetooth/hci_event.c
> +++ b/net/bluetooth/hci_event.c
> @@ -7671,8 +7671,7 @@ static void hci_le_remote_conn_param_req_evt(struct=
 hci_dev *hdev, void *data,
>  =09cp.interval_max =3D ev->interval_max;
>  =09cp.latency =3D ev->latency;
>  =09cp.timeout =3D ev->timeout;
> -=09cp.min_ce_len =3D 0;
> -=09cp.max_ce_len =3D 0;
> +=09hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
>=20
>  =09hci_send_cmd(hdev, HCI_OP_LE_CONN_PARAM_REQ_REPLY, sizeof(cp), &cp);
>=20
> diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> index ece4d8e44713..8e0e07e86c72 100644
> --- a/net/bluetooth/hci_sync.c
> +++ b/net/bluetooth/hci_sync.c
> @@ -8205,8 +8205,7 @@ int hci_le_conn_update_sync(struct hci_dev *hdev, s=
truct hci_conn *conn,
>  =09cp.conn_interval_max=09=3D cpu_to_le16(params->conn_max_interval);
>  =09cp.conn_latency=09=09=3D cpu_to_le16(params->conn_latency);
>  =09cp.supervision_timeout=09=3D cpu_to_le16(params->supervision_timeout)=
;
> -=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
> -=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
> +=09hci_le_conn_ce_len(hdev, &cp.min_ce_len, &cp.max_ce_len);
>=20
>  =09return __hci_cmd_sync_status(hdev, HCI_OP_LE_CONN_UPDATE,
>  =09=09=09=09     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
> diff --git a/net/bluetooth/mgmt_config.c b/net/bluetooth/mgmt_config.c
> index ccba61f94977..fae9df18b577 100644
> --- a/net/bluetooth/mgmt_config.c
> +++ b/net/bluetooth/mgmt_config.c
> @@ -95,6 +95,8 @@ int read_def_system_config(struct sock *sk, struct hci_=
dev *hdev, void *data,
>  =09=09HDEV_PARAM_U8(hdt_def_format);
>  =09=09HDEV_PARAM_U16(hdt_def_rates);
>  =09=09HDEV_PARAM_U8(eks_oppt);
> +=09=09HDEV_PARAM_U16(le_conn_min_ce_len);
> +=09=09HDEV_PARAM_U16(le_conn_max_ce_len);
>  =09} __packed rp =3D {
>  =09=09TLV_SET_U16(0x0000, def_page_scan_type),
>  =09=09TLV_SET_U16(0x0001, def_page_scan_int),
> @@ -133,6 +135,8 @@ int read_def_system_config(struct sock *sk, struct hc=
i_dev *hdev, void *data,
>  =09=09TLV_SET_U8(0x0022, hdt_def_format),
>  =09=09TLV_SET_U16(0x0023, hdt_def_rates),
>  =09=09TLV_SET_U8(0x0024, eks_oppt),
> +=09=09TLV_SET_U16(0x0025, le_conn_min_ce_len),
> +=09=09TLV_SET_U16(0x0026, le_conn_max_ce_len),
>  =09};
>=20
>  =09bt_dev_dbg(hdev, "sock %p", sk);
> @@ -241,6 +245,8 @@ int set_def_system_config(struct sock *sk, struct hci=
_dev *hdev, void *data,
>  =09=09case 0x001d:
>  =09=09case 0x001e:
>  =09=09case 0x0023:
> +=09=09case 0x0025:
> +=09=09case 0x0026:
>  =09=09=09exp_type_len =3D sizeof(u16);
>  =09=09=09break;
>  =09=09case 0x001f:
> @@ -444,6 +450,14 @@ int set_def_system_config(struct sock *sk, struct hc=
i_dev *hdev, void *data,
>  =09=09case 0x0024:
>  =09=09=09hdev->eks_oppt =3D !!TLV_GET_U8(buffer);
>  =09=09=09break;
> +=09=09case 0x0025:
> +=09=09=09WRITE_ONCE(hdev->le_conn_min_ce_len,
> +=09=09=09=09   TLV_GET_LE16(buffer));
> +=09=09=09break;
> +=09=09case 0x0026:
> +=09=09=09WRITE_ONCE(hdev->le_conn_max_ce_len,
> +=09=09=09=09   TLV_GET_LE16(buffer));
> +=09=09=09break;
>  =09=09default:
>  =09=09=09bt_dev_warn(hdev, "unsupported parameter %u", type);
>  =09=09=09break;
>=20
> ---
> base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> change-id: 20261208-le-conn-ce-len-958daa49ed99
>=20
> Best regards,
> --
> Andrea Mastellone <artu72@gmail.com>
>=20
>=20
> 
