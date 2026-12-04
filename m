Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796399001;
	b=OPVqL1Dy0Yg+bJSnd9dGFcw3DSIW4H6hFBjd+nDyBe8kBxTCvQH7m/PBPmH5RteWsUlp
	 tq8pVbpKpMNIq23BrdiRB3TyFckYS7S7a8dI4L1Ktu0vPdvyYA0Ba8xNR7HfqfgqVsofu
	 ZquASxSj4J9ChAnxO70JEP8D4qqLoegXBO5/hRB0m27w82xdB/HmDV8GYhhf7saro9tQw
	 lsYby3/vvvRJZQDgwibhcJmvAD10j5iHOsvi6o4W5h+95Ae1rxC/QSUYzRs9aC8JaLVzd
	 1OimpZp5covHtquFIxJhQbAwvk3timq6hN2C30h+kpXEpATuMxz8SrkovTmS8MFERpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
	b=O0uiffMYYjWFuj6QkcPwBO3KNUiuHRRkVx2nvuHXBf8H1McRMEQfrzaW5XKZY2gPw9zE
	 Pj3QHTNEUKChJCsWVjqL4MVzqXBDlSvMTJAn0qIRr12EaUIhjkiVd5w+8IoljzKXKjbyZ
	 e8ammxSDy5LcMegqITSWA4NMQYc2U/77JGt87NtDd+2KJJ0rsA9pH0L4jhID4lk58JvyW
	 JPFVGrW1z+b5j5YvN7TUHlN9eL/Qm+w+8tEWq9BoQ1RJgQjazIbe513UNdgaPD6ZjmeC1
	 +wpP7z8rVQxIC4g2wWX5kE3yjueiEXxX5oGiVSAu4eE+dC0b7o7f6UvhxI/a+LF7FPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5zNzvwh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A08606A6A8
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 15:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A08606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5zNzvwh
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b315dd057bso6583747b3.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 07:43:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796398999; cv=none;
        d=google.com; s=arc-20260327;
        b=sh0KPI+65+4N8xnDboNmoHwSFeTDxjcQfFsje3zVfxSAO2FAIeZTjIEinQQJ28EK5L
         s8beeKw03OYFj8LlpGJWjki3AeZZmYEcsE6idOxWFi9NoBWM52bJgIDEAXpCs/BEjJtJ
         ponsH8/zcjuNeCkFaTqUTiQtNIQWRJJp2emgiNAn+FYK9lypxj4FuKdcniG1hbImOsbY
         tGlGfmQmCCptcOfJ53Q5ucNoeagQ1Rr6pgdm/ubG9pkS2KYxWpxZUhGc5NF3ek289qHn
         GEBoOWk9LW5JsvX+4vpTa+JC7oIvnOmDWxV0TUy0csk3nbIfFVlIi4FYtpsS9VBbMLIZ
         xi2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
        fh=LF/xQJWdmacWis/5Qlvxjui1q/lXyfnnDkV9J2CeIHU=;
        b=OIo1ZWU1ga1jgYdsQRtl6WsFoi136bld4dSQeksSyHTqbWDKa95nF65OH3nO3ki8mh
         tmGC7CTmDTJn9T+J5bmB3VNrBXL1hLDP+XrGFxyX/aD+fv/w+QeNl517l/eAV41g/dFG
         HcWSBkxhfV7mTi/WhOgT0F297CnNF8hemb1K0LxXGJ2CCk8PHMZNzwhVw+0RCuw1vufl
         +aYT/X1rPhZQw23LzN7R1Eh4cMhrndVAYj5g2wCfnA0pdemQquWoMtsjncHUFUPua5T0
         Vg2GT/q+hPwmZZGJDV7ExBqYuvG8kyecfQiuuFVh8+jfAMCnxca9nvIa8kOKrYhi5Eq3
         ZZ6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398999; x=1797003799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
        b=p5zNzvwhkZRry5+d8rqwx31euwxsOfwOaxBpg9TSfzQuDWkWVVThKpybS/ZZEBrvVK
         /I3mC3iO4XL4bwSf8Fhcy9pm5WfUMbF49BqEjRYi3GzEsy7yDMcMpTZEP4OtE51czr7j
         2TVM0bUdHb5Q4Zfiz0fGOsKCVeNM90wWZCNJfdReqip90fBuo20UlRFewyLG/DLtKt3a
         ERe6RUNHDGx71wdG11wo3c1CSj1k8nh9sg0Tdv2+co7teAPXwTYOH2KJPfzIxxqF9eL7
         MrB9djn69lx/BqsDHhwor4PxStpZZzmRvwZZTQfqe/+i/6A50/K2NyalQyKGdoXRO8vV
         k0hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398999; x=1797003799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MPyLai3iTZzSYA4KcM/77LAFlkR0Vqc8r7FRQJnrFvs=;
        b=gxHzdMlkP6Z8laIzzW3Qoz9wmeDKeoL073NBCvG3eHnuraRsQLYr+AFsNg6ug+/RsT
         9Yi4D3G/fwKJLMCeWzIqJuFfzAJ5QeJAEHbEZ8wYV9KqDaOeC531J+ypuCZ6217ZZRu5
         FKJZimNZ8F6H86q+H9+elYIbm/dmDWmfGcemNtBPd7EI55xt/TcRyugFnK5QOuUjl9zK
         smQtTFX019LGLbrgx5tIkFznSFSHwHEcSZJCBt6TUJeic2axiAJ1jI/PDwsNN2XvMWM+
         N/dgOrpGxLDa1BTwCUN0EtsL9//EO9R0lcMi9wdydpXsxGdAWLquLafVjEUf5dhS67gt
         btIA==
X-Forwarded-Encrypted: i=1; AL+hErGHJRaFBmaIZel+ZewQrSZd8u0SORGMMjEVDcKGfwiS5W/7nn7Y2nG/nPUS6ehxV4d/br81hXZrUQtBQYNmrT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlvmgPt7GI7DwurN5tgVn1rhv8Rf4e2Tuy41rOf9/2+SS7Y6M1
	bj8zVU90nWGngWH0loradlNWfFT3MYkRn3o0NW9Fc8vJu3fCE8TueCq65tGDgastgt6sOxcKS0G
	QelpTH5ypVbEgfRCbKmYYrvUJpyyoK0s=
X-Gm-Gg: AZFdTZc1X7qWejBLwvP+EkAgi2BD8t5z3rqKXpdvK/+DiwN3h1Nf1trk/gxexmJshzi
	+V+KstnOC9QfAaTHKviwTAxGY1COPPAoWplJ63ulD9vipD/8eSVRo457K1NirCQ2k8XnS3p0Ri1
	2SHCeubiSVL0No/c1NsA7gRzJk8wRhtyCM6eI2l5DUClXG/yv28D3ne6QdUGhNFnJ0KhdDBj48A
	Emb4Gl13uCBuNw/HdWFH5h/GmMMroWeNtOZhzQcC2+YrzC4xI4jo5627jUJ7Hx8r3DoLaWvbwXS
	Itknz7NuepO2jArxXMCxcIaJCrLaoX+kdqw9fy7O5DkEJqh8Q3BXd9fEMRGiqM0kO9BWYlMqLY+
	+O7hg15I7/UsYV75A7bk3+/C3376f1P7PZu6G+92r5MJSlIpujui3uUtWNrWBVec7oIRAEgq2Fg
	PRtfDMd1ZqRzHYuBcwyn/ahId4q4SNT6K4CQ7mPadestZjIfAcpVFRbWOugsA=
X-Received: by 2002:a05:690c:6d08:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b660d7cb28mr13259747b3.41.1796398999519; Fri, 04 Dec 2026
 07:43:19 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061237.1776685-1-alex.zhou@oss.nxp.com>
In-Reply-To: <20261201061237.1776685-1-alex.zhou@oss.nxp.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 4 Dec 2026 10:43:08 -0500
X-Gm-Features: Aa3M54rpDXI77dv6pVbopRzTznZbaEN0plU_S4rqC0mQjjtdDZoDKRM-VoQRqA0
Message-ID: <CABBYNZLSVNuBrDszWCkUiPWrC3nh_2F+acno03CaO2-1mraw4g@mail.gmail.com>
Subject: Re: [PATCH v1] Bluetooth: btnxpuart: fix power sequencing and
 baudrate on reopen
To: alex.zhou@oss.nxp.com
Cc: linux-kernel@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
	sherry.sun@nxp.com, marcel@holtmann.org, lgirdwood@gmail.com, 
	broonie@kernel.org, neeraj.sanjaykale@nxp.com, amitkumar.karwar@nxp.com, 
	song.xue_1@nxp.com, alex.zhou@nxp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alex,

On Tue, Dec 1, 2026 at 1:12=E2=80=AFAM <alex.zhou@oss.nxp.com> wrote:
>
> From: Alex Zhou <alex.zhou@nxp.com>
>
> Manage the optional vcc regulator on HCI open and close instead of
> keeping it enabled for the entire driver lifetime. Track the enable
> state to balance regulator references. Release any retained reference
> on removal.
>
> Separate reset control from regulator state and enable non-persistent
> setup when vcc is present so firmware setup runs again after power loss.
> Close the UART if regulator enable fails.
>
> After firmware download, initialize the UART and tracked baudrate to
> fw_init_baudrate. When firmware is already running, restore the tracked
> baudrate instead of unconditionally switching to fw_init_baudrate.
>
> Signed-off-by: Alex Zhou <alex.zhou@nxp.com>
> ---
>  drivers/bluetooth/btnxpuart.c | 78 ++++++++++++++++++++++++++++++-----
>  1 file changed, 68 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.=
c
> index 5c730e336114..1d8e54229567 100644
> --- a/drivers/bluetooth/btnxpuart.c
> +++ b/drivers/bluetooth/btnxpuart.c
> @@ -210,12 +210,14 @@ struct btnxpuart_dev {
>         enum bootloader_param_change timeout_changed;
>         enum bootloader_param_change baudrate_changed;
>         bool helper_downloaded;
> +       bool supply_enabled;
>
>         struct ps_data psdata;
>         struct btnxpuart_data *nxp_data;
>         struct pwrseq_desc *pwrseq;
>         struct reset_control *pdn;
>         struct hci_uart hu;
> +       struct regulator *supply;
>  };
>
>  #define NXP_V1_FW_REQ_PKT      0xa5
> @@ -890,6 +892,40 @@ static bool fw_dump_in_progress(struct btnxpuart_dev=
 *nxpdev)
>         return test_bit(BTNXPUART_FW_DUMP_IN_PROGRESS, &nxpdev->tx_state)=
;
>  }
>
> +static int btnxpuart_disable_supply(struct btnxpuart_dev *nxpdev)
> +{
> +       int err;
> +
> +       if (!nxpdev->supply || !nxpdev->supply_enabled)
> +               return 0;
> +
> +       err =3D regulator_disable(nxpdev->supply);
> +       if (err)
> +               bt_dev_err(nxpdev->hdev,
> +                          "Failed to disable vcc regulator: %d", err);
> +       else
> +               nxpdev->supply_enabled =3D false;
> +
> +       return err;
> +}
> +
> +static int btnxpuart_enable_supply(struct btnxpuart_dev *nxpdev)
> +{
> +       int err;
> +
> +       if (!nxpdev->supply || nxpdev->supply_enabled)
> +               return 0;
> +
> +       err =3D regulator_enable(nxpdev->supply);
> +       if (err)
> +               bt_dev_err(nxpdev->hdev,
> +                          "Failed to enable vcc regulator: %d", err);
> +       else
> +               nxpdev->supply_enabled =3D true;
> +
> +       return err;
> +}
> +
>  static bool process_boot_signature(struct btnxpuart_dev *nxpdev)
>  {
>         if (test_bit(BTNXPUART_CHECK_BOOT_SIGNATURE, &nxpdev->tx_state)) =
{
> @@ -1458,9 +1494,12 @@ static int nxp_setup(struct hci_dev *hdev)
>                 err =3D nxp_download_firmware(hdev);
>                 if (err < 0)
>                         return err;
> +               serdev_device_set_baudrate(nxpdev->serdev, nxpdev->fw_ini=
t_baudrate);
> +               nxpdev->current_baudrate =3D nxpdev->fw_init_baudrate;
>         } else {
>                 bt_dev_info(hdev, "FW already running.");
>                 clear_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
> +               serdev_device_set_baudrate(nxpdev->serdev, nxpdev->curren=
t_baudrate);
>         }
>
>         snprintf(device_string, 30, "BTNXPUART_DEV=3D%s", dev_name(&serde=
v->dev));
> @@ -1469,9 +1508,6 @@ static int nxp_setup(struct hci_dev *hdev)
>                    event_string);
>         kobject_uevent_env(&serdev->dev.kobj, KOBJ_CHANGE, envp);
>
> -       serdev_device_set_baudrate(nxpdev->serdev, nxpdev->fw_init_baudra=
te);
> -       nxpdev->current_baudrate =3D nxpdev->fw_init_baudrate;
> -
>         ps_init(hdev);
>
>         if (test_and_clear_bit(BTNXPUART_IR_IN_PROGRESS, &nxpdev->tx_stat=
e))
> @@ -1707,9 +1743,24 @@ static int btnxpuart_open(struct hci_dev *hdev)
>         if (err) {
>                 bt_dev_err(hdev, "Unable to open UART device %s",
>                            dev_name(&nxpdev->serdev->dev));
> -       } else {
> -               set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> +               return err;
>         }
> +       set_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> +
> +       if (hci_test_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP)) {
> +               clear_bit(BTNXPUART_FW_DOWNLOAD_ABORT, &nxpdev->tx_state)=
;
> +               set_bit(BTNXPUART_FW_DOWNLOADING, &nxpdev->tx_state);
> +       }
> +
> +       err =3D btnxpuart_enable_supply(nxpdev);
> +       if (err)
> +               goto close_serdev;
> +
> +       return 0;
> +
> +close_serdev:
> +       clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> +       serdev_device_close(nxpdev->serdev);
>         return err;
>  }
>
> @@ -1724,7 +1775,7 @@ static int btnxpuart_close(struct hci_dev *hdev)
>                 nxpdev->rx_skb =3D NULL;
>         }
>         clear_bit(BTNXPUART_SERDEV_OPEN, &nxpdev->tx_state);
> -       return 0;
> +       return btnxpuart_disable_supply(nxpdev);
>  }
>
>  static int btnxpuart_flush(struct hci_dev *hdev)
> @@ -1888,10 +1939,13 @@ static int nxp_serdev_probe(struct serdev_device =
*serdev)
>         if (IS_ERR(nxpdev->pdn))
>                 return PTR_ERR(nxpdev->pdn);
>
> -       err =3D devm_regulator_get_enable(&serdev->dev, "vcc");
> -       if (err) {
> -               dev_err(&serdev->dev, "Failed to enable vcc regulator\n")=
;
> -               return err;
> +       nxpdev->supply =3D devm_regulator_get_optional(&serdev->dev, "vcc=
");
> +       if (IS_ERR(nxpdev->supply)) {
> +               err =3D PTR_ERR(nxpdev->supply);
> +               if (err !=3D -ENODEV)
> +                       return dev_err_probe(&serdev->dev, err,
> +                                            "Failed to get vcc regulator=
\n");
> +               nxpdev->supply =3D NULL;
>         }
>
>         if (nxp_m2_connector_is_available(&serdev->ctrl->dev)) {
> @@ -1944,6 +1998,9 @@ static int nxp_serdev_probe(struct serdev_device *s=
erdev)
>         if (bacmp(&ba, BDADDR_ANY))
>                 hci_set_quirk(hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
>
> +       if (nxpdev->supply)
> +               hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
> +
>         err =3D hci_register_dev(hdev);
>         if (err < 0) {
>                 dev_err(&serdev->dev, "Can't register HCI device\n");
> @@ -1993,6 +2050,7 @@ static void nxp_serdev_remove(struct serdev_device =
*serdev)
>         }
>
>         ps_cleanup(nxpdev);
> +       btnxpuart_disable_supply(nxpdev);
>         hci_unregister_dev(hdev);
>         reset_control_assert(nxpdev->pdn);
>         if (nxpdev->pwrseq)
> --
> 2.34.1

Sashiko flagged a couple of problems with these changes:

https://sashiko.dev/#/patchset/20261201061237.1776685-1-alex.zhou%40oss.nxp=
.com

--=20
Luiz Augusto von Dentz
