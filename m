Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314090;
	b=yY4KL3jftrLftlbQx4FgFZJO/4pGIDUYpYD6CChJYc3gHECiFNbFs2B/MYfnQ6pMIRxS
	 qNyORn4/vwe9a6dtJL3Z9SLtfohZTW2CYHbs5Dxhb4lCURGNUjhPG3KDyTlKmgZnsMvfD
	 p+oWmDOiN4La7P8sVvAHghl5Mwxax+EhkzJHbgyaAeodcbkMjvicZaZkXoxG+6v07Tnz1
	 jdOhMpXSi1IllqiKX9vUL5P6RUqJFp+Omab41bADRIWSvJY/ub54Vo2NEka8e5upPHWwJ
	 Iotl6TzwwPrUATOtusNt7EHuZ9jR6aMB/6i6DFFtLgAccNAswfIxOC1/M0zDESP/A8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NSl07a5KkpANzpeZU4HCNP8BCrMnAbv9FCkTKeiezO0=;
	b=mOBihis53bPWAzqfpgxyFrhVjEuEnJi9IRITVEflCOuRah32obczOoz5BTLU/K8mAAM5
	 HmVf383c7ZQn4DXqQMHb45nYrWNngTRhOga38F2yMuvH067hTobWPfOBI4otmwyHrDABP
	 nVDdPBwDCOWAe2t305NxOcR3h2dfXb88U1r0K9w0tODTPSkfypJ3gEaJZU5jlv+4JQr8M
	 fU5AqyPZiXQFxN6GwLGLQnw6I1DdAH+pxNSnXmdoiyouuox7CGqrLxklBCaPd6R/lb/Vq
	 h5jyfA5LyfAoHNYes6hg46Rb1w34yi5qdGDcYv76eaBwer3WdSp1jKzGZQ0gW10Mqrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCf7adNj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CDB606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 16:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CDB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCf7adNj
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b335eeb340so125478507b3.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 08:08:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796314089; cv=none;
        d=google.com; s=arc-20260327;
        b=JCouVCfWc28JMP/tkteINj8elX/5Pxi0uawt+1EJd5hJGu6kT2mJSLAfTvU4e5TVmY
         9gPHPtRown/BeLLVc7TSnmtLcILwVBofnjIYnxo4D2ZYWim25fWCXh/AYpouRsfRlkot
         Ulcu33WUSbX3MzeBSOMXXbsMzfS1VH97bTA58xWoKUNEBVIffBSGnDxIGjETLe3qyCS1
         EuTB97q/DL0ybWCQ47nvYeqoPDO7hE7IpW/6e1D3UjAQhEbauT3AyHzJ3utIk67RJqLs
         jLfqt+JhJnFHyHd63WynibvWcNpB6O2kTKTUWDrS22POI9OSLGTRq/+a+1h1GZlonVba
         AUiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NSl07a5KkpANzpeZU4HCNP8BCrMnAbv9FCkTKeiezO0=;
        fh=LUWgbrUuhMtahyXO6QT454ErJE9yEFx36d0SI3GxXhQ=;
        b=ourQRhGMh2UklVr/Oo/v75Ubl9nSxvOXLCPKYZI+jL++uJEYCbGFgHzdF/dI1qn9EE
         kqjOY6TiUbRdgLz9xsT2zN32fyY3VBvkQZcH3FsiJQ5f5qFTcp21QhMOfrOF2Po6/gTm
         mYhBKjNJ3CBxDlvvaLIKruxqE2R7W4+N48sTTEjgy6SCH41SdnCJ68k8CJoQBGQbI05s
         kzf5jheoseihXpGQOQPPS+lHXBQB+PspViyW6b5Xit1apyA7i97+HzLcyqW17L73Thnt
         gTYAtZoZZ5oJJK+XCRP8BBHU/6ShbiUMMhKQxfFuX7cxJf44HlsFjUEh5v0H5RXQP8xq
         whIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796314089; x=1796918889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NSl07a5KkpANzpeZU4HCNP8BCrMnAbv9FCkTKeiezO0=;
        b=iCf7adNjWy7fuiKaFojEvADR8xh244CML05Zhpgl+oECZYOB6LtMCz93sXI5GmbUcB
         RTf3R/kK7r8UBl1FCkA41BB9vacFksvVgEiFvE5CCpawg4KDyfYmuKtOmI8MjRBtS7QV
         nlyTpD5QlbPwujO/jQhsYIvKaNxQvZlTGqZr+slvUYqWWEM6kDyN9snenPQ5o7qDdA04
         emO3e0791RLB2MUbN2cB9SPnwQoMyHkvffRQJn4zrbrIfnLZNSf8ER5dXq+9E1vXqxtD
         bCB8Dr6HfpmYBiyli0Vgr2SzO/JeAxsz1dQgehXkTuacme2gTh8GjKhnihFSgzE2mKpN
         Usjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314089; x=1796918889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSl07a5KkpANzpeZU4HCNP8BCrMnAbv9FCkTKeiezO0=;
        b=z+DhApx/UxBbs4+l0VBpsCmzJqeiadNPQYtp767hRCfKwWWOQbxOWbU6Em7tBHah7h
         7mXx5qArOydtF8TNIv6VTkZ97iFsbNm3dohgY5+7xXC+rCCM252mQlJgmTaWtOIdB3J6
         rzweQxyiA3PCXTx6tzqBdbR+IAi53EnRESbgjoOSFrh7e+XwS6ssTL3jsP+Q+4UfHr76
         bheGBFFRYoTPm9LVDNFU1sfXgUSC+eG4lHEf3ulexs4JA2gyoG69YIR+zvCLjGPPhsJX
         Kr3tXZd0ewzhIipuBc/gM5k6hRoLzCeWbHYWApyAH01p6fO+kRR6OAFqNGZCa7I7CfWz
         cFpg==
X-Gm-Message-State: APuU4Z+CWc+pa85qBBtlJafkuX+Pcl1zboVGNQpt5SHazinDjJipRv3/
	1iPUhwH5NWfeHflhV7pekAFPpGBVtp7mvmQdmrrN5nHzYulHAV/DPZT0JPFu+nq61G9V85HNv31
	PSzcUIXTY2lpt4h6vyZrNcNPSuOvGz7g=
X-Gm-Gg: AZFdTZdd4nnmViTuM2fZ7WPtdvMPLnx5197vnNGYMdLIRHp7SN/pYUs6Wd0MaI+9xQ2
	JyhAryZMWCBwf58bdpXNPS2/PGWIxyjJ6WWNpuBPrPz+k36j0Qurz2dcY5UY1Gskh71afHRtLpx
	rb8t9st5B22UFTy3m7yp9PX3khZ4wib80gyrcCIJP0s91PTo+wiOAF+VvaL8UTgs9ENu5aNH2SF
	otA+3zWQkVoCoMf5cxmrt1VX2/Fu/hdHg1plEfbI0j3p2iHlalRxZ0Ngz5wHPYPp7VEMYXqY8Z9
	aX5F2s4+6CgFmxqnFu2rB/0qZut11Dvhiir7+DtNxo0enQxI+5hFzFE9aalBgjHMH0UaZOZHB9T
	OAmIELeom5KeuepL211dCccOM+S8wTganF5AWx3ZiFZQGFPgs3Tm+QBZxajoT4fZVXzyQahpb7e
	kpJ2wBlVkISreaGKgtaT5jGMTEz0KAHw3ZZpBYQWIr3yuLNwegaHTV4UwMITA=
X-Received: by 2002:a05:690c:b19:b0:8b4:c1ef:a252 with SMTP id
 00721157ae682-8b5204dad73mr162650887b3.77.1796314088595; Thu, 03 Dec 2026
 08:08:08 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203015454.3566161-1-cochcoder@proton.me> <20261203015454.3566161-3-cochcoder@proton.me>
In-Reply-To: <20261203015454.3566161-3-cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 11:07:56 -0500
X-Gm-Features: Aa3M54pCMjIMozJJB9w0s0inz42811ijBnSh6Aqtm7YNn7r6MdkN8eWG-mC0ln4
Message-ID: <CABBYNZKVKddYsJMgwE6sXXjFw3fwT1FA0Z0wZLBTwiEgk_QL5g@mail.gmail.com>
Subject: Re: [RFC PATCH v2 2/2] Bluetooth: Add LE connection event length requests
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Wed, Dec 2, 2026 at 8:55=E2=80=AFPM Kyle Pepper <cochcoder@proton.me> wr=
ote:
>
> Allow connected Central LE sockets to request advisory connection
> event length hints without replacing the live interval, latency or timeou=
t.
> Keep the request on the shared connection and preserve it in later update=
s.
>
> Expose queued or executing work as -EINPROGRESS in an optional extended
> getter. Report the final error without clearing a newer pending request.
> Four-byte reads return the requested hint prefix. HCI completion confirms
> the procedure outcome, not reserved airtime.
>
> AI assistance: Codex (GPT-6).
>
> Signed-off-by: Kyle Pepper <cochcoder@proton.me>
> ---
> Base: bluetooth-next 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5.
>
> BlueZ companion:
> https://lore.kernel.org/linux-bluetooth/20261202160403.226082-1-cochcoder=
@proton.me/
>
> Changes in v2:
> - Skip locking and completion state on synchronous cancellation.
> - Take the reference and pending count before queueing; undo both on fail=
ure.
>
>  include/net/bluetooth/bluetooth.h |  13 +++++
>  include/net/bluetooth/hci_core.h  |   5 ++
>  net/bluetooth/hci_conn.c          | 106 ++++++++++++++++++++++++++++++++=
+++++-
>  net/bluetooth/hci_event.c         |   4 +-
>  net/bluetooth/hci_sync.c          |  13 ++++-
>  net/bluetooth/l2cap_sock.c        |  73 ++++++++++++++++++++++++++
>  6 files changed, 208 insertions(+), 6 deletions(-)
>
> diff --git a/include/net/bluetooth/bluetooth.h b/include/net/bluetooth/bl=
uetooth.h
> index 777bc1a03..720d30d63 100644
> --- a/include/net/bluetooth/bluetooth.h
> +++ b/include/net/bluetooth/bluetooth.h
> @@ -358,6 +358,19 @@ struct bt_codecs {
>
>  #define BT_SCM_PKT_SEQNUM      0x05
>
> +#define BT_LE_CONN_EVENT_LEN   23
> +/* Connection-wide advisory hints in 0.625 ms units; zero is unspecified=
. */
> +struct bt_le_conn_event_len {
> +       __u16 min;
> +       __u16 max;
> +};
> +
> +struct bt_le_conn_event_len_state {
> +       struct bt_le_conn_event_len request;
> +       /* Zero, -EINPROGRESS, or the last completed request's negative e=
rrno. */
> +       __s32 status;
> +};

I don't think Im willing to add such a sockopt for entering a low
level arguments, besides this should really be considered a connection
parameter so it probably needs to be loaded with a MGMT command.

>  __printf(1, 2)
>  void bt_info(const char *fmt, ...);
>  __printf(1, 2)
> diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci=
_core.h
> index 4aa0b49ae..88c805bd9 100644
> --- a/include/net/bluetooth/hci_core.h
> +++ b/include/net/bluetooth/hci_core.h
> @@ -786,6 +786,10 @@ struct hci_conn {
>         __u16           le_conn_interval;
>         __u16           le_conn_latency;
>         __u16           le_supv_timeout;
> +       __u16           le_min_ce_len;
> +       __u16           le_max_ce_len;
> +       unsigned int    le_ce_pending;
> +       int             le_ce_status;
>         __u16           le_rate_interval;
>         __u16           le_subrate;
>         __u16           le_rate_latency;
> @@ -2493,6 +2497,7 @@ void *hci_recv_event_data(struct hci_dev *hdev, __u=
8 event);
>
>  u32 hci_conn_get_phy(struct hci_conn *conn);
>  int hci_conn_set_phy(struct hci_conn *conn, u32 phys);
> +int hci_conn_set_le_event_len(struct hci_conn *conn, u16 min, u16 max);
>
>  /* ----- HCI Sockets ----- */
>  void hci_send_to_sock(struct hci_dev *hdev, struct sk_buff *skb);
> diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
> index 5b7526a85..69901d23f 100644
> --- a/net/bluetooth/hci_conn.c
> +++ b/net/bluetooth/hci_conn.c
> @@ -536,8 +536,8 @@ static int le_conn_update_sync(struct hci_dev *hdev, =
void *data)
>         cp.conn_interval_max    =3D cpu_to_le16(d->max);
>         cp.conn_latency         =3D cpu_to_le16(d->latency);
>         cp.supervision_timeout  =3D cpu_to_le16(d->to_multiplier);
> -       cp.min_ce_len           =3D cpu_to_le16(0x0000);
> -       cp.max_ce_len           =3D cpu_to_le16(0x0000);
> +       cp.min_ce_len           =3D cpu_to_le16(conn->le_min_ce_len);
> +       cp.max_ce_len           =3D cpu_to_le16(conn->le_max_ce_len);
>         timeout                 =3D conn->conn_timeout;
>
>         hci_dev_unlock(hdev);
> @@ -604,6 +604,108 @@ void hci_le_conn_update(struct hci_conn *conn, u16 =
min, u16 max, u16 latency,
>         }
>  }
>
> +static int le_conn_event_len_sync(struct hci_dev *hdev, void *data)
> +{
> +       struct hci_conn *conn =3D data;
> +       struct hci_cp_le_conn_update cp =3D {};
> +       u16 timeout;
> +
> +       hci_dev_lock(hdev);
> +
> +       if (!hci_conn_valid(hdev, conn) || conn->state !=3D BT_CONNECTED)=
 {
> +               hci_dev_unlock(hdev);
> +               return -ENOTCONN;
> +       }
> +
> +       /* Change only the local hints, preserving the live link paramete=
rs. */
> +       cp.handle =3D cpu_to_le16(conn->handle);
> +       cp.conn_interval_min =3D cpu_to_le16(conn->le_conn_interval);
> +       cp.conn_interval_max =3D cpu_to_le16(conn->le_conn_interval);
> +       cp.conn_latency =3D cpu_to_le16(conn->le_conn_latency);
> +       cp.supervision_timeout =3D cpu_to_le16(conn->le_supv_timeout);
> +       cp.min_ce_len =3D cpu_to_le16(conn->le_min_ce_len);
> +       cp.max_ce_len =3D cpu_to_le16(conn->le_max_ce_len);
> +       timeout =3D conn->conn_timeout;
> +
> +       hci_dev_unlock(hdev);
> +
> +       return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CONN_UPDATE,
> +                                      sizeof(cp), &cp,
> +                                      HCI_EV_LE_CONN_UPDATE_COMPLETE,
> +                                      timeout, NULL);
> +}
> +
> +static void le_conn_event_len_complete(struct hci_dev *hdev, void *data,
> +                                      int err)
> +{
> +       struct hci_conn *conn =3D data;
> +
> +       /* A cancelled entry is completed synchronously from
> +        * hci_cmd_sync_dequeue(), which hci_conn_del() calls with hdev->=
lock
> +        * already held, so taking it here would self-deadlock. The conne=
ction
> +        * is being torn down and nobody can still wait for this request,=
 so
> +        * only drop the reference taken when the request was queued.
> +        */
> +       if (err =3D=3D -ECANCELED)
> +               goto done;
> +
> +       hci_dev_lock(hdev);
> +       /* An older completion must not mark a newer queued request ready=
. */
> +       if (!--conn->le_ce_pending)
> +               conn->le_ce_status =3D err > 0 ? -bt_to_errno(err) : err;
> +       hci_dev_unlock(hdev);
> +
> +       if (err)
> +               bt_dev_dbg(hdev, "LE connection event length request fail=
ed (%d)",
> +                          err);
> +
> +done:
> +       hci_conn_put(conn);
> +}
> +
> +/* Device must be locked. The values describe the local request, not air=
time. */
> +int hci_conn_set_le_event_len(struct hci_conn *conn, u16 min, u16 max)
> +{
> +       struct hci_dev *hdev =3D conn->hdev;
> +       u16 old_min, old_max;
> +       int err;
> +
> +       if (conn->type !=3D LE_LINK || conn->role !=3D HCI_ROLE_MASTER)
> +               return -EOPNOTSUPP;
> +
> +       if (!hci_conn_valid(hdev, conn) || conn->state !=3D BT_CONNECTED)
> +               return -ENOTCONN;
> +
> +       if (min > max)
> +               return -EINVAL;
> +
> +       old_min =3D conn->le_min_ce_len;
> +       old_max =3D conn->le_max_ce_len;
> +       conn->le_min_ce_len =3D min;
> +       conn->le_max_ce_len =3D max;
> +
> +       /* Queued work reads the latest request under the device lock. */
> +       if (hci_cmd_sync_lookup_entry(hdev, le_conn_event_len_sync, conn,
> +                                     le_conn_event_len_complete))
> +               return 0;
> +
> +       hci_conn_get(conn);
> +       conn->le_ce_pending++;
> +       err =3D hci_cmd_sync_queue(hdev, le_conn_event_len_sync,
> +                                conn,
> +                                le_conn_event_len_complete);
> +       if (err) {
> +               conn->le_min_ce_len =3D old_min;
> +               conn->le_max_ce_len =3D old_max;
> +               conn->le_ce_pending--;
> +               hci_conn_put(conn);
> +       } else {
> +               conn->le_ce_status =3D -EINPROGRESS;
> +       }
> +
> +       return err;
> +}
> +
>  /* Device _must_ be locked */
>  void hci_sco_setup(struct hci_conn *conn, __u8 status)
>  {
> diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
> index ff5238e8e..afd7e3141 100644
> --- a/net/bluetooth/hci_event.c
> +++ b/net/bluetooth/hci_event.c
> @@ -7640,8 +7640,8 @@ static void hci_le_remote_conn_param_req_evt(struct=
 hci_dev *hdev, void *data,
>         cp.interval_max =3D ev->interval_max;
>         cp.latency =3D ev->latency;
>         cp.timeout =3D ev->timeout;
> -       cp.min_ce_len =3D 0;
> -       cp.max_ce_len =3D 0;
> +       cp.min_ce_len =3D cpu_to_le16(hcon->le_min_ce_len);
> +       cp.max_ce_len =3D cpu_to_le16(hcon->le_max_ce_len);
>
>         hci_send_cmd(hdev, HCI_OP_LE_CONN_PARAM_REQ_REPLY, sizeof(cp), &c=
p);
>
> diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
> index ee426ffea..f1d0ed7c3 100644
> --- a/net/bluetooth/hci_sync.c
> +++ b/net/bluetooth/hci_sync.c
> @@ -8188,14 +8188,23 @@ int hci_le_conn_update_sync(struct hci_dev *hdev,=
 struct hci_conn *conn,
>  {
>         struct hci_cp_le_conn_update cp;
>
> +       hci_dev_lock(hdev);
> +
> +       if (!hci_conn_valid(hdev, conn) || conn->state !=3D BT_CONNECTED)=
 {
> +               hci_dev_unlock(hdev);
> +               return -ENOTCONN;
> +       }
> +
>         memset(&cp, 0, sizeof(cp));
>         cp.handle               =3D cpu_to_le16(conn->handle);
>         cp.conn_interval_min    =3D cpu_to_le16(params->conn_min_interval=
);
>         cp.conn_interval_max    =3D cpu_to_le16(params->conn_max_interval=
);
>         cp.conn_latency         =3D cpu_to_le16(params->conn_latency);
>         cp.supervision_timeout  =3D cpu_to_le16(params->supervision_timeo=
ut);
> -       cp.min_ce_len           =3D cpu_to_le16(0x0000);
> -       cp.max_ce_len           =3D cpu_to_le16(0x0000);
> +       cp.min_ce_len           =3D cpu_to_le16(conn->le_min_ce_len);
> +       cp.max_ce_len           =3D cpu_to_le16(conn->le_max_ce_len);
> +
> +       hci_dev_unlock(hdev);
>
>         return __hci_cmd_sync_status(hdev, HCI_OP_LE_CONN_UPDATE,
>                                      sizeof(cp), &cp, HCI_CMD_TIMEOUT);
> diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
> index 4e7787ec0..2cbbae604 100644
> --- a/net/bluetooth/l2cap_sock.c
> +++ b/net/bluetooth/l2cap_sock.c
> @@ -591,6 +591,50 @@ static int l2cap_sock_getsockopt_old(struct socket *=
sock, int optname,
>         return err;
>  }
>
> +static int l2cap_sock_conn_event_len(struct sock *sk,
> +                                    struct bt_le_conn_event_len *len, in=
t *status, bool set)
> +{
> +       struct l2cap_chan *chan =3D l2cap_pi(sk)->chan;
> +       struct l2cap_conn *conn;
> +       bool have_conn;
> +       int err =3D 0;
> +
> +       l2cap_chan_lock(chan);
> +       conn =3D l2cap_chan_conn(chan);
> +       if (!conn) {
> +               l2cap_chan_unlock(chan);
> +               return -ENOTCONN;
> +       }
> +       l2cap_conn_get(conn);
> +       l2cap_chan_unlock(chan);
> +
> +       /* Match the device -> connection -> channel -> socket lock order=
. */
> +       hci_dev_lock(conn->hcon->hdev);
> +       have_conn =3D l2cap_chan_lock_conn(chan);
> +       lock_sock(sk);
> +
> +       if (l2cap_chan_conn(chan) !=3D conn || sk->sk_state !=3D BT_CONNE=
CTED ||
> +           !hci_conn_valid(conn->hcon->hdev, conn->hcon) ||
> +           conn->hcon->state !=3D BT_CONNECTED) {
> +               err =3D -ENOTCONN;
> +       } else if (conn->hcon->type !=3D LE_LINK) {
> +               err =3D -EOPNOTSUPP;
> +       } else if (set) {
> +               err =3D hci_conn_set_le_event_len(conn->hcon, len->min, l=
en->max);
> +       } else {
> +               len->min =3D conn->hcon->le_min_ce_len;
> +               len->max =3D conn->hcon->le_max_ce_len;
> +               *status =3D conn->hcon->le_ce_status;
> +       }
> +
> +       release_sock(sk);
> +       l2cap_chan_unlock_conn(chan, have_conn);
> +       hci_dev_unlock(conn->hcon->hdev);
> +       l2cap_conn_put(conn);
> +
> +       return err;
> +}
> +
>  static int l2cap_sock_getsockopt(struct socket *sock, int level, int opt=
name,
>                                  sockopt_t *sopt)
>  {
> @@ -613,6 +657,21 @@ static int l2cap_sock_getsockopt(struct socket *sock=
, int level, int optname,
>                 return -ENOPROTOOPT;
>
>         len =3D sopt->optlen;
> +       if (optname =3D=3D BT_LE_CONN_EVENT_LEN) {
> +               struct bt_le_conn_event_len_state event_len;
> +
> +               err =3D l2cap_sock_conn_event_len(sk, &event_len.request,
> +                                               &event_len.status, false)=
;
> +               if (err)
> +                       return err;
> +
> +               len =3D min_t(size_t, len, sizeof(event_len));
> +               if (copy_to_iter(&event_len, len, &sopt->iter_out) !=3D l=
en)
> +                       return -EFAULT;
> +
> +               sopt->optlen =3D len;
> +               return 0;
> +       }
>
>         l2cap_chan_lock(chan);
>         lock_sock(sk);
> @@ -959,6 +1018,20 @@ static int l2cap_sock_setsockopt(struct socket *soc=
k, int level, int optname,
>         if (level !=3D SOL_BLUETOOTH)
>                 return -ENOPROTOOPT;
>
> +       if (optname =3D=3D BT_LE_CONN_EVENT_LEN) {
> +               struct bt_le_conn_event_len event_len;
> +
> +               if (optlen !=3D sizeof(event_len))
> +                       return -EINVAL;
> +
> +               err =3D copy_safe_from_sockptr(&event_len, sizeof(event_l=
en),
> +                                            optval, optlen);
> +               if (err)
> +                       return err;
> +
> +               return l2cap_sock_conn_event_len(sk, &event_len, NULL, tr=
ue);
> +       }
> +
>         l2cap_chan_lock(chan);
>         lock_sock(sk);
>
>


--=20
Luiz Augusto von Dentz
