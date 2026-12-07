Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674950;
	b=GmYG3h7E25ADWY/BB9Z/eYD1QqV2kYHQHbkwtJedKH2vC/1jeDmKgUb+7VW43NuviSkk
	 wCVJ0Qie/aX8nq+VHh7+3KxFOCPaFYKffs6eAnsJxshstCGVT7rlnWGSNamoU99Q0y2aZ
	 OgukgKroQWovSAX5Z/KMB2EiJeKpUdsRMGi16wgY8fKtu2zzwXdXdeelM+b/7WvbrKzN7
	 Ub6ExXBpMU4dTU0Yb5erTxWE54xU849j0ksKg8JV+xAuNGF7PXActGpBky73JDHIzrMHV
	 AW7+Rj2e+iVtoI2WFNVLoPf+8mAFrbJIOemPB1om/m5mbPT/RSiXSFk0sXthHwUirJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=p8CdW7N9V4DRi7tdq4H9cAdKeTwCUD0/erIYTIf6NbI=;
	b=P7O+0KqW9PkqjNG1XsY707vu+dIy33Qs7IrshhMODe1oHYczPveC4ucxcT5lAfNUnAHS
	 FnaLNFmP0Sq+Y0g6sDll1GP9HVF7wClbI7jvu6rMaz/FluYDsA6+LGGGq/scG74gLtTAL
	 8KxEOxBThIQ2n1hCQDcujSSXoG9XPRiSU+qAM51u6Lj0b1YfcQ1AYKBiU6Pby7/q68R6n
	 SFYeEZ3dvHEk173P0fc13uP/8v/HypyXD4fAYoZ2c8mbWmOBu3y9xzZF/RDrygIhKLYmS
	 aVNeHLFOXR6GfGMf58UmplQROYNjoUDCeeLAcxHr/kdQrWDXPPZgSu6ATmzy9iGbHIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m23Pkvei;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD09606A32D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 20:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD09606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m23Pkvei
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dc7eb1442so3259903d50.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 12:22:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674949; cv=none;
        d=google.com; s=arc-20260327;
        b=HEz7DzeWWmont0J+vVeOZVbZ0+KtjHb5CrMIo2REU852cD+4xAhfj9r+seGvTwtDNm
         xm5+6cl3cxVoHIqb6CptLK2fTUaWMC8zRNs2lkWIjTDZMKxjQJp8s6pdttkJAG/qgNM4
         J559GZnAfDKfvogirGvsEa+P5x5vPUjk39dd8VPijqM4Lwn6ZKtl5gTHUsGPAhi+Aipg
         zWAJUPrTyC4RrJw3AEOZDczIYHtVLn7HC5DcXWTwXwBOnIDJ0U8R0yaRxcedJLBnAUyl
         Lr5WdZ5u5vuy7hFnXHxt9gMTxUncSgic1OJpTcOVWBcqBWjIZgFUVJMERpDbkW5tS8hQ
         cSMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p8CdW7N9V4DRi7tdq4H9cAdKeTwCUD0/erIYTIf6NbI=;
        fh=JqfdGqO4cx3tBLNo8JkhzSGwKJw37F2A9w0E+Ytm1No=;
        b=Vhyj3KMzNhv9BukCOe3vEHV3z4sw9T9Gb/OWrCWZS7F9+/vtHQNARd+04Kv7Ng+grz
         PugwVlkcBXomMpEQQfli/PbbSKNBvxu/C1ipSEsd8Ha+16wuLIzA+aUjO9Iw+161m+S5
         fvhZIl3xlOXframWKGzGtcg2LurRLOkeMzkVOD5Fvpq5iqFUgZ6pCjHOzrhiL13ezICm
         EumU0emWqAjvGbCt7fUqWvdoa3cu6NT1L3/PQDrVZymm4m6o2Iavpey5pxwdnugmqvfA
         /1po8HGlwg/jmrp/WzVVCxICtZqj5P6985Ccf22XI4TXqT9gfh+GId1S+4NzCzCxvDxe
         sntg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674949; x=1797279749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p8CdW7N9V4DRi7tdq4H9cAdKeTwCUD0/erIYTIf6NbI=;
        b=m23PkveiJwHP1GyVgpkfzVRorPUL4QUHKlBkhnhc6+2uazRenRj0smdXdx6NYjA8vA
         N9BC13zxFXDYAj5jgOH5cYhvYdj/Xk3WPqj+fUMLdLkMf8zAVmCRFkOoQzMyHpfCFds3
         uskU7MFTA0gBP3z9BIb+dBAIOagwhgXWmp+LyxXp82F3vocSIQ3STf7VUT9NEYIo0GZ+
         IMkszGJuU7PtKWLhlk35sgYqdtJxCWFUKPxXvvV7UrFm0KWnJtyn5WSG5vhRcTLCx5ZZ
         00NI0ZO5kU/G4gSzq8Ul2C1rt4gfTYmnlru3BuwIr+SwhGBhcZtsmYVi7m2OVwS5SkCS
         QlCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674949; x=1797279749;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8CdW7N9V4DRi7tdq4H9cAdKeTwCUD0/erIYTIf6NbI=;
        b=VIngXzTX2EBmNKO4nC+6zLOIOvzC2CScRZFOULg8HCgkTt9VS3g7f/k4pzMWSF8Yoy
         bqMjXgPWOF7XBtVENQeFb7QrBhDqPmXvze2+D/NsDXrtWS43eD6trp51dYC/SODg95Rp
         QOGg6younRiBP9IS8hGBTf1mPl/Ot8ymEzMuW/CBwTccUHqv7hsMWqRR7lowob06T/F9
         AlsUZ7LcJjtaU4pyAo0tXspjdpmU9JBooM7t4rngPFNO7wp7QOthCUUGJv3/mU7j9HgB
         zqJyjkt6bWRPuZM58S5Mw+OxbyYEFZZi1UMOPk+342W1aiGhY7aV3CnFy0vgdiZG7u+j
         xZUw==
X-Gm-Message-State: AB4q+uFaEMw+zrh5VkChaMZsOr0vVpSj5MC0A4QBuXmIGQbj8JwoeD4V
	oo6mWthmuAd3dPvNfU8np9eoGdKb4/2nJrAMhTTJy5YfMUj726LqdRGg2uQ44C/EJQ9tPNMMS9T
	cnJ2E+pPIZ00PE8p/nHSKts6iDYxZ99M=
X-Gm-Gg: AZFdTZfLgcRGRNwRmxaMqBAY8cZzD/S42v8D7ti6DX4uIl+Y6j7uPjeuE/v195Z6Gwf
	po2U0lQGpWf1MhH1e6c6tDCfc+PJB9M2pVS1NH936gfBEIdQpdor1pipxXNDj6722PWxHm3pQKc
	RCWD/07CJAxAYjg2mpnN3fZDlPW7PtuT4Oppyz1lLzH6X37w5p00lBTO/rpquu+iDOg+iHPH+A5
	PDI5BSKGWxPwYzNbjj0y1L/C4Ao8TVcYKpnOilIywPW3Hw/J337WVuViw62bYpJvHweYHPPGkKv
	NPIlT33zbnpBGYMuUWsv9gq1ybmG/Ug7qTSzi0Iv0WRlIPspJheXzfBvgtnaJj0nOjCUpzI+4oH
	LeSzUnvU9aQ5BP0r082pX/EGK6rol6eGuUaOlsZqK6R726cl0cOf3QdXvkUbjw/6c2wpUVH/56S
	I+PtO5G3ONWKDQ8A+S+7a8J4xk+DsC+IEb6qvnkKeCOhVI4X/4YI7wwZOm
X-Received: by 2002:a05:690e:a4a:b0:67c:1907:922a with SMTP id
 956f58d0204a3-67f6ec7707emr6171234d50.18.1796674948886; Mon, 07 Dec 2026
 12:22:28 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207143213.3804076-1-chandrashekar.devegowda@intel.com>
In-Reply-To: <20261207143213.3804076-1-chandrashekar.devegowda@intel.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:22:17 -0500
X-Gm-Features: Aa3M54rTsyynmt2zDmPEnDtzhNdX4kFUOhQhKdGPsYJQtaljjtW9avTLXvSSdSs
Message-ID: <CABBYNZJhW3WrydajwCCC4Z8aQndq2qWkdBO6KNYGc-Bs92AzzA@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] Bluetooth: btintel: Add TOP silent reset hooks
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Cc: linux-bluetooth@vger.kernel.org, chethan.tumkur.narayan@intel.com, 
	kiran.k@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chandru,

On Mon, Dec 7, 2026 at 9:33=E2=80=AFAM Chandrashekar Devegowda
<chandrashekar.devegowda@intel.com> wrote:
>
> TOP silent reset is a lighter recovery than PLDR. After the FLR reprobe
> the transport has to restart the controller by replaying the Intel soft
> reset itself, so btintel_boot() must stop before sending it and the boot
> address parsed from the firmware must be kept.
>
> Add an INTEL_TOP_RESET flag so btintel_boot() returns -ECANCELED and
> the transport can run its own TOP silent reset instead of the Intel
> soft reset. Cache boot_addr in struct btintel_data for the replay.
>
> No change until a transport sets INTEL_TOP_RESET.
>
> Signed-off-by: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com=
>
> ---
> Changes in v8:
> - Add the motivation to the commit message and reword the closing line
>   (Paul Menzel).
> - Hoist hci_get_priv() out of the firmware parsing loop and comment the
>   boot_addr cache invalidation; document that boot_addr 0 means none
>   (Paul Menzel).
> - Explain the TOP reset error on the operational firmware and say it
>   falls back to PLDR (Paul Menzel).
> - Rebase on the latest bluetooth-next master.
>
> v7: https://lore.kernel.org/linux-bluetooth/20261119174014.3355314-1-chan=
drashekar.devegowda@intel.com/
>
>  drivers/bluetooth/btintel.c | 25 +++++++++++++++++++++++++
>  drivers/bluetooth/btintel.h |  2 ++
>  2 files changed, 27 insertions(+)
>
> diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
> index ca98bd106b86..623012b91b07 100644
> --- a/drivers/bluetooth/btintel.c
> +++ b/drivers/bluetooth/btintel.c
> @@ -1323,8 +1323,13 @@ static bool btintel_firmware_version(struct hci_de=
v *hdev,
>                                      const struct firmware *fw,
>                                      u32 *boot_addr)
>  {
> +       struct btintel_data *data =3D hci_get_priv(hdev);
>         const u8 *fw_ptr;
>
> +       /* Invalidate the cache, a different image is about to be parsed =
*/
> +       if (hdev->bus =3D=3D HCI_PCI)
> +               data->boot_addr =3D 0;
> +
>         fw_ptr =3D fw->data;
>
>         while (fw_ptr - fw->data < fw->size) {
> @@ -1342,6 +1347,9 @@ static bool btintel_firmware_version(struct hci_dev=
 *hdev,
>
>                         *boot_addr =3D le32_to_cpu(params->boot_addr);
>
> +                       if (hdev->bus =3D=3D HCI_PCI)
> +                               data->boot_addr =3D *boot_addr;
> +
>                         bt_dev_info(hdev, "Boot Address: 0x%x", *boot_add=
r);
>
>                         bt_dev_info(hdev, "Firmware Version: %u-%u.%u",
> @@ -2150,6 +2158,13 @@ static int btintel_boot(struct hci_dev *hdev, u32 =
boot_addr)
>         ktime_t calltime;
>         int err;
>
> +       /* Let the transport replace the Intel soft reset for a TOP reset=
 */
> +       if (hdev->bus =3D=3D HCI_PCI &&
> +           btintel_test_flag(hdev, INTEL_TOP_RESET)) {
> +               bt_dev_info(hdev, "TOP silent reset requested, skipping I=
ntel soft reset");
> +               return -ECANCELED;
> +       }
> +
>         calltime =3D ktime_get();
>
>         btintel_set_flag(hdev, INTEL_BOOTING);
> @@ -3949,6 +3964,7 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hd=
ev,
>         struct intel_version_tlv new_ver;
>         struct btintel_data *data =3D hci_get_priv(hdev);
>         u8 hw_variant =3D INTEL_HW_VARIANT(ver->cnvi_bt);
> +       bool top_reset =3D btintel_test_flag(hdev, INTEL_TOP_RESET);
>
>         bt_dev_dbg(hdev, "");
>
> @@ -3965,6 +3981,9 @@ int btintel_bootloader_setup_tlv(struct hci_dev *hd=
ev,
>         for (int i =3D 0; i < __INTEL_NUM_FLAGS; i++)
>                 btintel_clear_flag(hdev, i);
>
> +       if (top_reset)
> +               btintel_set_flag(hdev, INTEL_TOP_RESET);
> +
>         btintel_set_flag(hdev, INTEL_BOOTLOADER);
>
>         data->unlocker =3D false;
> @@ -3972,6 +3991,12 @@ int btintel_bootloader_setup_tlv(struct hci_dev *h=
dev,
>         /* Resolve UEFI variable trust before DSBR and SAR consume them *=
/
>         btintel_get_guid_lock_status(hdev);
>
> +       if (top_reset && ver->img_type =3D=3D BTINTEL_IMG_OP) {
> +               bt_dev_warn(hdev,
> +                           "TOP reset requested but the controller runs =
the operational firmware instead of the bootloader, falling back to PLDR");
> +               return -EALREADY;
> +       }
> +
>         /* Legacy unlocker flow (BlazarI / BlazarIW / BlazarU / Gale Peak=
):
>          * Boot ROM -> unlocker.sfi -> IML -> OPFW
>          *
> diff --git a/drivers/bluetooth/btintel.h b/drivers/bluetooth/btintel.h
> index 71d91e2e3dcc..750b563d1a7c 100644
> --- a/drivers/bluetooth/btintel.h
> +++ b/drivers/bluetooth/btintel.h
> @@ -267,6 +267,7 @@ enum {
>         INTEL_ACPI_RESET_ACTIVE,
>         INTEL_WAIT_FOR_D0,
>         INTEL_UNLOCKER_LOADED,
> +       INTEL_TOP_RESET,
>
>         __INTEL_NUM_FLAGS,
>  };
> @@ -276,6 +277,7 @@ struct btintel_data {
>         int (*acpi_reset_method)(struct hci_dev *hdev);
>         u32 cnvi_bt;
>         u8      guid_lock_status;
> +       u32 boot_addr;  /* PCIe only; 0 if the firmware has no BOOT_ADDR =
*/
>         bool    unlocker;
>  };
>
>
> base-commit: 2892a50b803affec7150e401867f729e9ae17169
> --
> 2.43.0

Sashiko flagged even more problems with this version compared to the last:

https://sashiko.dev/#/patchset/20261207143213.3804076-1-chandrashekar.deveg=
owda%40intel.com

--=20
Luiz Augusto von Dentz
