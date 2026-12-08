Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746715;
	b=iWWLNivWbKFNQLSzW6yqKLmfM2ZDXcTHvJ/OyopUFNYLWM/EDKQaZIbGB+0sv5ojmDRs
	 HDZDiUP2LtU37xqkRx6FI5z2of34H3yNA9MuO7JAOgYAdb+B/wh8/nIxsQwN60EGBZeIe
	 TJFXB30L/sq1WG3nJHqs9wMYp6eOeSENDK/2bwXaeYOSCeJDDIdCstwOzx3KOxptxIIy5
	 RZds3300ndOzCJc1UVD+oP1Pkh8JkAqfJKFINNQK3vpycpy9Y2x5LSTbyns14Ctq3ZjnG
	 vhmgkMgDgC5d0CkDbh9KrqXerS5r1x88YkfSimb0JDftuaza6Ook6AWBYFX0fXZL79A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
	b=eKolMyckfTLPdfRaESzTiTH997tZz9yr0ESdXUj8YNUMI15S2Gxos7hDtzsJuBh0BD2S
	 l/QmPE9ArD+WYKA+ekgjYJu6gC0fwg5kD6aOPHPbDxVOnemCp35Ygm60Qu7GvK0i0k4yb
	 N3G3Kg8LaZPwLEFDNaoV+0uq3I9+/XtB0I+hr0u0dtgq+iQy9+pRR7f+FrolFcyDMBZU5
	 D/Sm4U2XeJEKVPZ0y3xqmZMxC/W+pOpr3wPmX8hr2P4TPM3LxI115I1ZsGEaqF5CtnHU7
	 0+dNSGL5ORNop7UZV9mEWljfmenQXLMXoVCXpkTpTCE6qaGEDkvqPzJWZEP0eqM8GQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2LNB+ru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5735A606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5735A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2LNB+ru
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4f4095a7aso422367b3.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:18:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746714; cv=none;
        d=google.com; s=arc-20260327;
        b=VwW8WwiwENJ172eYkvho6ttVKiWxLB6QsJsxifO//lmLAVqYVc54WN4fioJ5XHW0E4
         Sz9XD+cyMyjD7bPuJOnV82IXbZHqXJ/EYKciSN0Rd5HrIwtTXTd4VtI9ZHOThb6lqSl4
         MqaQYzSYCIUFJXQcWMwxpVDip+tUYlpX2RocHrLlKsKPAMt/mwxsDLU/L6yCxSflv4sB
         vQ1CWvoERpqIfu1IykfduM3HTa0iaw0GLjjRbCOQet/ytjxuKTwI8kxVdPEQ1FxvjYlx
         FmztfZ9hQSQio7QPqNc0BpO8bBvnSlYhGUzLYKEsAn43AR/UBjEgPe6vfLxz5ab3UoCn
         OyQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
        fh=0TRVjPNUGCcMZ+5WLG+uVaB6Me70KNh38EMv6b8jbxw=;
        b=CG8fPDvIGr8Md9Nc+gCoQYwCCyrKXtnK8sGFELLInuXlN0nfgMV2z/BYE2c3bfVLEM
         F182lA7CxniQjcg4n8ElgMRrZhypVBxEiPHqFqP1jVXR3JmY4707ATGm2pYhRH3+Kfno
         lMojCCxTEWXDuBmHLUPZcFz4DOyOYrFwce3vstZHpRstSKs03jJBp6BSTw9Ya2D2MO0F
         Cox5Eaj7RY0RUGII8BZ6Y6Yhcs5zIoBFJT2+B4UGipFBKj4dHmxP1Ldl8MoJgw+VDShQ
         280GILTSFtwk9ZE/F/om4a50Ut/ulepkEUqB9MQI/2M6NoewUzCRXcXObI8lli9Qf+JS
         vDTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746714; x=1797351514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
        b=Z2LNB+ruvA7gvo8KK32QFvcwwGeXInEqk8Xx/V/BbiWs5HPCsIWCnqoAB7dSYOekWF
         oeSf81olfTxeJ/uED16PuINXiIUCxJSKsf3tlEw1hdyd+oC6hKByhJY36YtReKfqynqB
         /LHG169G9Ez/Z6x0QsWy8xhJhA19OL2g5Cxzvgd1UA5GuYeucsndgQ+sOpvz6yDNNmEM
         wdoeMRB6p9/q9hY6fOKjCpLfD4fZiVjPIjyQWcMtj5DzRVn+vXGMHZ+3nOi3iP/Hk9Jg
         pd1/6tLQfg5IKmac3uQNJeEnIa3hLMZXg7VJVua10uJiBywmZCWaoeRt7HkiU5yCND2Z
         j4wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746714; x=1797351514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q79Dod8dkSBKVwyhRUTVyWGHtLgS5QkTeIl10J+iIgI=;
        b=CEiR/RjHsuLB7fz8qCLp1pCv+ICoWytMpEWqXej1rLFqtFzhlkqwyhdVJ81UWAaw+9
         Qv9NyaIPDFuk9jSwnfZ0E0KV7AQrYtZmHqxaYgS2tnbDH6Gi083u8sfIoTqwc4kpKWIw
         miUtcaCQywjdO5fXBDx4uhY+XjVohJe1eXdoy8ZrcDfRBUKIhW/MTzZRAPVQsm4hrZZS
         ffDq5X1OhiH5jjCgO5g9JQKF174wDfByxCQ0Xbu3OxqMLYPIEzR4oiK+hyBNDeyNPsO/
         WfLXwrTo4bssR/ivoVEJ0KGYKnEXZKZUlVD4F2T5bDozXLygLaFPsYTAIgempQQBHiue
         XoMg==
X-Forwarded-Encrypted: i=1; AL+hErEcmfVR/0xCqbLpuivvnD1tdcA58lqAl3sb6+akcNTumdDi4BTq5PCZXnLr+e/bUuhn0UwPoh2L4dbWGc2yx8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXQuRkFc7q2+06+MS8PZ5suTpJp48Gx1xXFZ68PAVyL+Kw2dUW
	Rl33rCvaLliJ0qUsQ8WkBcYBmDVGPX/6ecKGeyljlNL5AHXI4ON8mljpdcNZkLA4S2o7+fZW2EA
	+1Ot14EkWtnO+EDoCvgRPYMBBXUOKGto=
X-Gm-Gg: AZFdTZf5QY3m2GgCbEiJ4/x3tPhQHVfHCbXkxHU6EMlnOW27YwtvHj+MiVTAkihFqHb
	SSjj5EUzmdpmeDiJrwSE+RdyBQNiMVdSIlXudxiUYCOW3nfF8w0DrdxmCTbvq7yb8qL/e45paU2
	7BObOMPITc1ff934Tu/ab8b720FJYy6X7LDKhGV8n6ZVItjZ+POUfQAzdw2WmLGkp3ECNHztfAy
	7sv5JUipEvmYG3w+UIH2yrqPaq1bsukFUevhBYq+5ToTkzEXLu22ZPto4AHEszykNPvrykJ+WEG
	0UoqigHcCydztbC04IHv9muACV61ESDkgddmF8Dag/4EM4k63+CeXea1QoLqe7SFwFdv0tGTT+j
	3nXm85wHrQtYiah8W+96ZgeOkKwYEiGqBHvsjSamC+tOsAmNizL0HedQA2BrxcqOPX1x2Qq4BgH
	djknCOT8ZFCtjmSGuKckC50RzGRZMgUyYYdibUuuCM4ByUguif0p/t2Qdm
X-Received: by 2002:a05:690c:dd1:b0:8b0:d785:b850 with SMTP id
 00721157ae682-8b660d70becmr72995017b3.29.1796746714221; Tue, 08 Dec 2026
 08:18:34 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208103451.2650992-1-hildawu@realtek.com>
In-Reply-To: <20261208103451.2650992-1-hildawu@realtek.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:18:22 -0500
X-Gm-Features: Aa3M54rcWqa_6RZIjV_uykW9hVnS1eKby1qAW4v1lRxH-mZioCRLwLVBjyLFjP8
Message-ID: <CABBYNZKSdPKi0QRwMuW6_xv0eW=CLAeYTr1=yKYiR+KAJwb2hw@mail.gmail.com>
Subject: Re: [PATCH v12 0/2] Bluetooth: btrtl: Add firmware format v3 support
 and RTL8922D
To: Hilda Wu <hildawu@realtek.com>
Cc: marcel@holtmann.org, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alex_lu@realsil.com.cn, 
	jason_mao@realsil.com.cn, zoey_zhou@realsil.com.cn, max.chou@realtek.com, 
	kidman@realtek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hilda,

On Tue, Dec 8, 2026 at 5:34=E2=80=AFAM Hilda Wu <hildawu@realtek.com> wrote=
:
>
> This series adds support for the new Realtek firmware format v3 and for
> the first controller that uses it, the RTL8922D.
>
> Format v3 replaces the flat epatch container with a section/subsection
> layout that can carry several independently configurable images, selected
> by key id and IC cut, each with its own register fixups and optional
> per-image config file.  Patch 1 adds the parser and the downloader.  The
> new code lives in btrtl_enh.c, which is linked into the same module as
> btrtl_main.c, so the lifetime of the parsed image list follows the existi=
ng
> btrtl_device_info and no extra module or symbol_get() dependency is
> introduced.  Support for the existing v1 and v2 firmware is unchanged.
>
> Patch 2 adds the RTL8922D id table entry, the matching quirks and the
> MODULE_FIRMWARE() entries.  The firmware binary will be submitted to the
> linux-firmware project separately.
>
> Both patches are needed for a working RTL8922D. Patch 2 depends only on
> patch 1 and the series should be applied as a whole.
>
> btrtl.c is renamed to btrtl_main.c so that it and btrtl_enh.c can be
> built as one composite object while keeping the module name btrtl.ko.
> The CONFIG_BT_RTL option and the exported symbols are unchanged.
>
> v12 addresses the Sashiko review of v11; see the changelogs in patches 1
> and 2.
>
> Testing was done on RTL8922D over USB (0bda:a82d, chip id 55) with
> rtl8922du_fw.bin; the boot log is included in patch 1.
>
> Alex Lu (1):
>   Bluetooth: btrtl: Add firmware format v3 support
>
> Hilda Wu (1):
>   Bluetooth: btrtl: Add the support for RTL8922D
>
>  drivers/bluetooth/Makefile                  |   2 +
>  drivers/bluetooth/btrtl.h                   |  90 ++-
>  drivers/bluetooth/btrtl_enh.c               | 799 ++++++++++++++++++++
>  drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} | 233 ++++--
>  drivers/bluetooth/btusb_main.c              |  26 +-
>  5 files changed, 1068 insertions(+), 82 deletions(-)
>  create mode 100644 drivers/bluetooth/btrtl_enh.c
>  rename drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} (87%)
>
> --
> 2.34.1

Sashiko flagged a few more issues:

https://sashiko.dev/#/patchset/20261208103451.2650992-1-hildawu%40realtek.c=
om

--=20
Luiz Augusto von Dentz
