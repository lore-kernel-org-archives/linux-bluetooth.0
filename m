Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798559406;
	b=jT757uGGEujNGI5p2Xbhl4m28EWRTSZCJswojfM7+0D663gOHz6/OPZb4ceMnOrfgvfo
	 0Qw8HjdRnbfI+EidCzuVR9pHpDboI+9Sr6ZaNLTO8fgD2b9AJdUxpE88NcgOaaUak8jiE
	 uaou0x/8hajmaKyoHo98I2qAFw1CElBHcYN2T3JrmnU63isT3qe6z2A3hQxM71g17PaUU
	 420pkEgNadQTcDY8K1z8xYVZSJFQGVi7PFT8VjeZeT0Tc1ZZUmIumpWSkx1QWelYQp4Q6
	 fwDeU17NHkCABkbKb6Mdhj8U9Zcgnawv+/101hxyL4eQzf+p7K/suKDt0atL9vNmLUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=baWDvGwwWC1xgrIgUvbj7Ba/lgGC/c6LyAfRlOkC1xw=;
	b=5gTL9BSitBU4op1A9CtSF9xo6Xojz0A+LCnkx9m4heWGRZq8RDMS3cH2QARS1+KxpE76
	 /5UrPAjMQfqrWhj5YRrB0kY30MAEVA4Leu7NouJd1IcMexmdaCf72b8+wWVuLFVSxhv5p
	 1Tm8K36B9hDjlXeYuoaVNuRTGNevhHgjQNHAwC2NeIn3MG6t34kXFfwjoQAj/s9GqNrEn
	 UdqC4u2mnFi2sHWXlbyddOsI1s1hzG/SecsyeqoVcRBal44Ak0kX8GibUU/susgD1ZHNx
	 KsQuivYb47nTcFmSB3IVBLrVP8kgTz1Pqnci6ysBhjcXafTOzYgxnhPWqHdgzdfgmWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+FyEy6N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D69606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 15:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D69606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+FyEy6N
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68254bbabf3so1895132d50.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 07:50:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798559405; cv=none;
        d=google.com; s=arc-20260327;
        b=ld4lUCGoxi3EYX21o7O8mCLj8JuAj9gInwlXegLIGjKNK2sPF7PeByxbN2+AgCrv+x
         yfIDm4ZohcPrH29ycoDCLMMiRP4YGHmto2fggXRLl9GPFA7bQDrHmzTlE69s/boC37qg
         KSHEn15w4QFgRyNaSvSorx1ANHL8hwTWskmS2ZYzugWG8/ItBEdLLPY6z7mKPKrc7PSx
         9sRnQL4LBzNKduDUjpIQWRq+2PAhebmGuis8eTL91Vpk6Q/zFjbZbP9zfXB8VOR7n7Me
         TvYTKol0Bp6wD+4kqTRVH1IoWYFMZ7ALkmVrk6D7n7qXrUcE0tMpwh9t2wYT0SSzI7QV
         R1Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=baWDvGwwWC1xgrIgUvbj7Ba/lgGC/c6LyAfRlOkC1xw=;
        fh=mATEz9s6q/7Np5lPHR/AMjXE5EP25UQnLuykDjREq38=;
        b=WcXo+ULf3k6+5fiRNjHAmJHx50MEq/5GA9seCJy5O6VzqM7xOvSeBWE0ro4sKjR1fy
         INc/ISr0UbMJmThJQcYbRFxtwya/qD4oT7VX981XrxF+fQ2WcJqTX8lGoHt9q4LV4F/M
         fvjUNomk/xYGwW3x6ZAjkZDF1NHwhy9H6fk10rsusM2OMMbXGZMBBw00dIms04dqHxun
         5O7nVDVhKsKiC15XzjiDbaV7E+LkNeX2MCogMXjrkykY+g/cdXU5pjnyYiHD5FpJBGF1
         gfrot2IDeqCnnmH0bJe96OmbxaHskpSDzzBj4DJAcAYhXUcCHx3JNO0CD9d6TYtzmfSW
         IWMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559405; x=1799164205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=baWDvGwwWC1xgrIgUvbj7Ba/lgGC/c6LyAfRlOkC1xw=;
        b=C+FyEy6NQ+/RQ15LRzxh+FXD0uXfhpgqqACrMS+Pej2DQ3KvB5zV4LfJweOdO8Qtsg
         Se7URYAxPxwg/rmiJy/kTrTrtYCX68zSI7XrKy8Hb5yFaD8ZOphlqovy+jrxJvJPSoox
         6kFhsVo6t4c0EeIAL6/VJoIFoNl9MaKCvkaqEBkrNgsQYYPfUyEb9gqHrqyT5DGzh5zh
         KBgb0YbDsS+kqLSDxr2gUVUHeqZBj8+YCRSW0Cb+n+IpragSq7oabcEZE80fo/pFSWAR
         i8MU+oHrMA1+rblKtXD43w/+QtsHFhgBgAZjko4Fj3swf5lcFywDZzmOLYvQp1RKiM4b
         5Neg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559405; x=1799164205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baWDvGwwWC1xgrIgUvbj7Ba/lgGC/c6LyAfRlOkC1xw=;
        b=JNgNYal7Dgcl7+qkQ95S/2Qp7uu39Oo3NIuUNbypqSQY8eDsnAlJpIroVhQrT8cMGe
         cHCViNsx7BQ1jYPIdu36YX5p+IQYnYy4UjTUFe5XznYq4ejWB8/o99xO1sqlFwAI19UI
         r2FijeT+9O0bmgItxKZtSJS2YW3CLEhCc99S0/fAuV2dgrOHhPIHfqPT1jI23S0ijy7g
         P+6chZHOPm0MIMyzuyVpZg4DzsVL84E2oFDlzZA0keeIUtsrVEx8Zqfv6c9ipFY+lXdB
         NItcCNmrWlM1+TQkdy8eZBLyvASsrYI1/l8ys2PeKQBrIBtKwWhectLSDTsQYDzGSRCq
         C9FA==
X-Gm-Message-State: AB4q+uHQtYcWCI8IvsBcwJxFq4xBVAG/np4I4vtEKIDJcZaHADsEJFJi
	WhQMXsNy2hhYD1O54ZPYpMJQgTeNxmHBIgkF9WNXml1UitzenRNXn0rBUl1bb0DnQutW6WJ8AY8
	Um0Px64kU5mPavziFr4s9LnknfAPQHJA=
X-Gm-Gg: AZFdTZdPfZFevtdL6hSizZ+BWNMMqmWIisK7yihAogNR2FgXu1IDaLgPkTnSulbbINH
	GM5BMLF0j9UDvZrUwa5wuBJ/meMt0pjx9MaXfJywBpHzUDBKODTOs/D32bT0TMCv6aUdtfWelBA
	nL8SL3nAzkXab85wHbfqbGdivPGBfois/URgSTLnC8hjk08YYgXPdGhuty1OFJVkRas+TMJWI01
	vfgbsITZy2L7GsM5j8JyBrIS4xAOk7Ykyr1MvX/HJIbQ++SbaaKX3spnvvb1mxY6nQOHleeXyXA
	9PIxDuC/0mxE07PehD8KqZLDWTwWogUXp/JM2UaBCDYj7xsTNUA2GHJ3NGxkGYG8kMrya/bucGa
	5+ciqOFTve8BVxJm6dmVbpo+oxzrdq8EMRbJQ954X4a6xqwqOLmO0sqenobluKx02VgBFrAcz9C
	tXYMONDsYOT2XFpjJTAa6Zg7Imd1qJKSzrnvI2qtGs5frcdFZBeYQe7ZC+E1ZRXGbiBnBWWFBTC
	vghuH9Q
X-Received: by 2002:a05:690e:a44:b0:682:7a6a:fd46 with SMTP id
 956f58d0204a3-6827a6b1b86mr723655d50.98.1798559404777; Tue, 29 Dec 2026
 07:50:04 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211062837.22768-1-cochcoder@proton.me> <cover.1797037665.git.cochcoder@proton.me>
 <20261219060757.157042-1-cochcoder@proton.me> <20261219072337.459312-1-cochcoder@proton.me>
In-Reply-To: <20261219072337.459312-1-cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 29 Dec 2026 10:49:52 -0500
X-Gm-Features: Aa3M54p8SrBKz7_ceb-qcJkBHmx1-hkEulPsU5oy8Uz0LMVScHxIFIhlYXoP2xs
Message-ID: <CABBYNZJ-CgZ3OtjqSw5nnkxexsH3Gmn-489NqcoONHefZ6PpQA@mail.gmail.com>
Subject: Re: [RFC PATCH BlueZ v4] profiles/audio: Request the ASHA interval on
 the active LE link
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, artu72@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Sat, Dec 19, 2026 at 2:24=E2=80=AFAM Kyle Pepper <cochcoder@proton.me> w=
rote:
>
> Load Connection Parameters stores values for future connections. A
> one-second supervision timeout requested for streaming can carry over
> to the next connection and make reconnects less reliable.
>
> On kernels that advertise Update LE Connection Interval, request 20 ms
> once GATT discovery completes and retry at Acquire if discovery has
> finished. The controller update uses the existing latency and timeout
> and leaves the stored reconnect tuple alone.
>
> On older kernels retain the existing Acquire behavior even if GATT
> discovery is in progress. CoC setup and ASHA START continue without
> waiting for the interval change.
>
> Assisted-by: Codex:gpt-6.2-astra
> Assisted-by: Codex:gpt-6.2-sol
> ---
> Changes since RFC v3
> https://lore.kernel.org/linux-bluetooth/20261219060757.157042-1-cochcoder=
@proton.me/
>
> Rebase onto BlueZ master, keeping endpoint and transport cleanup on
> device removal. Cancel the pending discovery callback before cleanup.
> Retain the CoC PHY preference for controllers that rely on it.
> Keep the legacy Acquire request even while discovery is in progress.
>
> Linux companion for the live interval command
> https://lore.kernel.org/linux-bluetooth/20261219060120.116861-2-cochcoder=
@proton.me/
>
> The management opcode is provisional. The rebased combination still
> needs hardware validation.
>
>  doc/mgmt-protocol.rst | 28 ++++++++++++++++++++++++
>  lib/bluetooth/mgmt.h  |  9 +++++++-
>  profiles/audio/asha.c | 50 ++++++++++++++++++++++++++++++++++++++-----
>  src/adapter.c         | 31 +++++++++++++++++++++++++++
>  src/adapter.h         |  4 ++++
>  src/device.c          |  7 ++++++
>  src/device.h          |  2 ++
>  7 files changed, 125 insertions(+), 6 deletions(-)
>
> diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
> index c4e1421..5c5a877 100644
> --- a/doc/mgmt-protocol.rst
> +++ b/doc/mgmt-protocol.rst
> @@ -4278,6 +4278,34 @@ Possible errors:
>  :Invalid Index:
>  :Not Supported:
>
> +Update LE Connection Interval
> +`````````````````````````````
> +
> +:Command Code:         0x005f (provisional)
> +:Controller Index:     <controller id>
> +:Command Parameters:   Address (6 Octets)
> +:...:                  Address_Type (1 Octet)
> +:...:                  Interval (2 Octets)
> +:Return Parameters:    Address (6 Octets)
> +:...:                  Address_Type (1 Octet)
> +
> +Request an interval in units of 1.25 ms (range 6 to 3200) for an existin=
g
> +LE connection in the central role. Address_Type is 0x01 (LE Public) or
> +0x02 (LE Random). The controller uses the link's current peripheral late=
ncy
> +and supervision timeout. An interval that is already active needs no upd=
ate.
> +This command does not store parameters for a future connection.
> +
> +Successful Command Complete reports that the request was queued. The lin=
k
> +can disappear or reject the update after that. Observe the LE Connection
> +Update Complete event in an HCI trace to confirm the active interval.
> +
> +:Invalid Parameters:
> +:Invalid Index:
> +:Not Connected:
> +:Not Supported:
> +:No Resources:
> +:Failed:

Why do we need a different command when Load can update the interval?
Or is this meant for live connections while Load doesn't? In that case
perhaps we should allow updates as well. Anyway, new commands should
always come with their own patch and be accompanied by a mgmt-tester
test.

>  Events
>  ------
>
> diff --git a/lib/bluetooth/mgmt.h b/lib/bluetooth/mgmt.h
> index af71be8..f506158 100644
> --- a/lib/bluetooth/mgmt.h
> +++ b/lib/bluetooth/mgmt.h
> @@ -838,6 +838,12 @@ struct mgmt_cp_load_conn_subrate {
>         struct mgmt_conn_subrate params[];
>  } __packed;
>
> +#define MGMT_OP_UPDATE_LE_CONN_INTERVAL        0x005F
> +struct mgmt_cp_update_le_conn_interval {
> +       struct mgmt_addr_info addr;
> +       uint16_t interval;
> +} __packed;
> +
>  #define MGMT_EV_CMD_COMPLETE           0x0001
>  struct mgmt_ev_cmd_complete {
>         uint16_t opcode;
> @@ -1250,6 +1256,7 @@ static const char *mgmt_op[] =3D {
>         "Mesh Send Cancel",
>         "HCI Cmd Sync",
>         "Load Connection Subrate",
> +       [MGMT_OP_UPDATE_LE_CONN_INTERVAL] =3D "Update LE Connection Inter=
val",
>  };
>
>  static const char *mgmt_ev[] =3D {
> @@ -1339,7 +1346,7 @@ static const char *mgmt_status[] =3D {
>
>  static inline const char *mgmt_opstr(uint16_t op)
>  {
> -       if (op >=3D NELEM(mgmt_op))
> +       if (op >=3D NELEM(mgmt_op) || !mgmt_op[op])
>                 return "<unknown opcode>";
>         return mgmt_op[op];
>  }
> diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
> index 73f52cf..9d35e88 100644
> --- a/profiles/audio/asha.c
> +++ b/profiles/audio/asha.c
> @@ -39,6 +39,8 @@
>  #include "src/profile.h"
>  #include "src/service.h"
>  #include "src/shared/util.h"
> +#include "src/shared/att.h"
> +#include "src/shared/gatt-client.h"
>
>  #include "profiles/audio/asha.h"
>  #include "profiles/audio/media.h"
> @@ -63,8 +65,35 @@ struct bt_asha_device {
>         uint16_t imtu, omtu;
>
>         unsigned int resume_id;
> +       unsigned int gatt_ready_id;
>  };
>
> +#define ASHA_CONN_INTERVAL 0x0010 /* 20 ms in 1.25 ms units */
> +
> +static void asha_request_interval(struct bt_asha_device *dev)
> +{
> +       btd_device_request_le_interval(dev->device, ASHA_CONN_INTERVAL);
> +}
> +
> +static void asha_gatt_ready(bool success, uint8_t att_ecode, void *user_=
data)
> +{
> +       struct bt_asha_device *dev =3D user_data;
> +
> +       dev->gatt_ready_id =3D 0;
> +
> +       if (success)
> +               asha_request_interval(dev);
> +}
> +
> +static void asha_cancel_gatt_ready(struct bt_asha_device *dev)
> +{
> +       if (!dev->gatt_ready_id)
> +               return;
> +
> +       bt_gatt_client_ready_unregister(dev->asha->client, dev->gatt_read=
y_id);
> +       dev->gatt_ready_id =3D 0;
> +}
> +
>  static void asha_send_interval(struct bt_asha_device *asha_dev)
>  {
>         uint32_t interval;
> @@ -193,11 +222,11 @@ unsigned int bt_asha_device_start(struct bt_asha_de=
vice *asha_dev,
>  {
>         int ret;
>
> -       btd_device_set_conn_param(asha_dev->device,
> -                       0x0010 /* min interval =3D 1.25ms intervals =3D> =
20ms */,
> -                       0x0010 /* max interval =3D 1.25ms intervals =3D> =
20ms */,
> -                       0x000A /* 10 events' latency */,
> -                       0x0064 /* 1s timeout */);
> +       if (!btd_has_kernel_features(KERNEL_UPDATE_LE_CONN_INTERVAL))
> +               btd_device_set_conn_param(asha_dev->device, ASHA_CONN_INT=
ERVAL,
> +                               ASHA_CONN_INTERVAL, 0x000A, 0x0064);
> +       else if (bt_gatt_client_is_ready(asha_dev->asha->client))
> +               asha_request_interval(asha_dev);
>
>         ret =3D asha_connect_socket(asha_dev, cb, user_data);
>
> @@ -405,6 +434,8 @@ static void asha_source_device_remove(struct btd_serv=
ice *service)
>                 return;
>         }
>
> +       asha_cancel_gatt_ready(asha_dev);
> +
>         /* The endpoint and transport are normally unregistered on discon=
nect,
>          * but the service can also be removed without a disconnect callb=
ack
>          * (e.g. when the device is blocked), and their D-Bus objects wou=
ld
> @@ -509,6 +540,14 @@ static int asha_source_accept(struct btd_service *se=
rvice)
>                 return -1;
>         }
>
> +       /* Cached services can be accepted before discovery finishes. */
> +       client =3D asha_dev->asha->client;
> +       if (bt_gatt_client_is_ready(client))
> +               asha_request_interval(asha_dev);
> +       else
> +               asha_dev->gatt_ready_id =3D bt_gatt_client_ready_register=
(client,
> +                                       asha_gatt_ready, asha_dev, NULL);
> +
>         btd_service_connecting_complete(service, 0);
>
>         return 0;
> @@ -529,6 +568,7 @@ static int asha_source_disconnect(struct btd_service =
*service)
>                 return -1;
>         }
>
> +       asha_cancel_gatt_ready(asha_dev);
>         asha_source_endpoint_unregister(asha_dev);
>         bt_asha_reset(asha_dev->asha);
>
> diff --git a/src/adapter.c b/src/adapter.c
> index b1ce325..0017b9c 100644
> --- a/src/adapter.c
> +++ b/src/adapter.c
> @@ -4851,6 +4851,34 @@ static void load_conn_params(struct btd_adapter *a=
dapter, GSList *params)
>                 btd_error(adapter->dev_id, "Load connection parameters fa=
iled");
>  }
>
> +static void update_le_interval_complete(uint8_t status, uint16_t length,
> +                                       const void *param, void *user_dat=
a)
> +{
> +       if (status !=3D MGMT_STATUS_SUCCESS)
> +               DBG("Update LE connection interval: %s", mgmt_errstr(stat=
us));
> +}
> +
> +bool btd_adapter_request_le_interval(struct btd_adapter *adapter,
> +                               const bdaddr_t *peer, uint8_t type,
> +                               uint16_t interval)
> +{
> +       struct mgmt_cp_update_le_conn_interval cp;
> +
> +       if (!btd_has_kernel_features(KERNEL_UPDATE_LE_CONN_INTERVAL))
> +               return false;
> +
> +       bacpy(&cp.addr.bdaddr, peer);
> +       cp.addr.type =3D type;
> +       cp.interval =3D htobs(interval);
> +
> +       if (!mgmt_send(adapter->mgmt, MGMT_OP_UPDATE_LE_CONN_INTERVAL,
> +                       adapter->dev_id, sizeof(cp), &cp,
> +                       update_le_interval_complete, NULL, NULL))
> +               DBG("Could not queue LE connection interval request");
> +
> +       return true;
> +}
> +
>  void btd_adapter_load_conn_param(struct btd_adapter *adapter,
>                                 const bdaddr_t *peer, uint8_t bdaddr_type=
,
>                                 uint16_t min_interval, uint16_t max_inter=
val,
> @@ -11476,6 +11504,9 @@ static void read_commands_complete(uint8_t status=
, uint16_t length,
>                         DBG("kernel supports controller cap command");
>                         kernel_features |=3D KERNEL_HAS_CONTROLLER_CAP_CM=
D;
>                         break;
> +               case MGMT_OP_UPDATE_LE_CONN_INTERVAL:
> +                       kernel_features |=3D KERNEL_UPDATE_LE_CONN_INTERV=
AL;
> +                       break;
>                 default:
>                         break;
>                 }
> diff --git a/src/adapter.h b/src/adapter.h
> index 63016c8..440525b 100644
> --- a/src/adapter.h
> +++ b/src/adapter.h
> @@ -294,6 +294,7 @@ enum kernel_features {
>         KERNEL_HAS_RESUME_EVT           =3D 1 << 4,
>         KERNEL_HAS_EXT_ADV_ADD_CMDS     =3D 1 << 5,
>         KERNEL_HAS_CONTROLLER_CAP_CMD   =3D 1 << 6,
> +       KERNEL_UPDATE_LE_CONN_INTERVAL  =3D 1 << 7,
>  };
>
>  bool btd_has_kernel_features(uint32_t feature);
> @@ -306,6 +307,9 @@ bool btd_adapter_is_profile_allowed(struct btd_adapte=
r *adapter,
>                                         const struct btd_profile *profile=
);
>  void btd_adapter_reapply_allowed_uuids(struct btd_adapter *adapter);
>
> +bool btd_adapter_request_le_interval(struct btd_adapter *adapter,
> +                               const bdaddr_t *peer, uint8_t type,
> +                               uint16_t interval);
>  void btd_adapter_load_conn_param(struct btd_adapter *adapter,
>                                 const bdaddr_t *peer, uint8_t bdaddr_type=
,
>                                 uint16_t min_interval, uint16_t max_inter=
val,
> diff --git a/src/device.c b/src/device.c
> index 062c990..0b0d94d 100644
> --- a/src/device.c
> +++ b/src/device.c
> @@ -8583,6 +8583,13 @@ void btd_device_foreach_ad(struct btd_device *dev,=
 bt_ad_func_t func,
>         bt_ad_foreach_data(dev->ad, func, data);
>  }
>
> +bool btd_device_request_le_interval(struct btd_device *device,
> +                                       uint16_t interval)
> +{
> +       return btd_adapter_request_le_interval(device->adapter, &device->=
bdaddr,
> +                                               device->bdaddr_type, inte=
rval);
> +}
> +
>  void btd_device_set_conn_param(struct btd_device *device, uint16_t min_i=
nterval,
>                                         uint16_t max_interval, uint16_t l=
atency,
>                                         uint16_t timeout)
> diff --git a/src/device.h b/src/device.h
> index 7fb06a3..23ca424 100644
> --- a/src/device.h
> +++ b/src/device.h
> @@ -250,6 +250,8 @@ typedef void (*bt_device_ad_func_t)(void *data, void =
*user_data);
>
>  void btd_device_foreach_ad(struct btd_device *dev, bt_device_ad_func_t f=
unc,
>                                                         void *data);
> +bool btd_device_request_le_interval(struct btd_device *device,
> +                                       uint16_t interval);
>  void btd_device_set_conn_param(struct btd_device *device, uint16_t min_i=
nterval,
>                                         uint16_t max_interval, uint16_t l=
atency,
>                                         uint16_t timeout);
>
> base-commit: fc302ab6774cbf2ad20bd7a020bb0eff353863de
> --
> 2.56.1
>
>


--=20
Luiz Augusto von Dentz
