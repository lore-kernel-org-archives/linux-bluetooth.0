Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.158.144.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362627;
	b=crWxjZ9Abyenm24M9KpV4FstDSRpIsAX0CwdldPBsmy4eAlb3gDLfZCjLxO9UHa1+CEy
	 qUFfIy1T3RCS4KSwNyXoVNXy7NRHvL+fHi223p/9dn7Y1yi3cGCmY7b/y2oOc/AuIHVCu
	 zh5VgOBvpeqjxYoxO5X8tMr0oCice8a33hRUb5JCDrTx5tawRy242+LBfuHAGpmHvLnl/
	 xyAangED7zKFank6UsoZqYwvqr3zE2b70XgKKWfzOb0R0NofI+Rptbh0eAvrTWBi0YlFp
	 bYFXqpLeu7MrfQEdxwDc2108hME5vNiipEBIq/RplHTLT3h4g7oPPNxBUAR49WEQtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362627;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status;
	bh=JzTlzXXZ5sEvCpBaL7GeH6qToE5dI8HKaUtsGHClVO0=;
	b=lMvtlR7EoTQJ2tT05Ad0ya0Ny7ASsEq78AlJHrLeHUwFrg8U5iv9q+oViiinEoA5DCI6
	 hScw1Ubn7MjSldhVeMJyhLdbZ0o+G1cH2jTb82EUDhr3jCMbWGwMI9XYHSgURHVA/nV/h
	 4zIY/SHyHSAWkK/S2WJT4bgcLTt50pgM3UwjutypuDUJQTx5jh02dWGtPQX3tJOpO8Ipo
	 L9GoQ9UKb8qVFqtwYkQWbRCvXD7rVNM5rQO2TvhjXTIWKCYRD/3+6FgPwTWl7F384y9QP
	 Da5zC0P3qpAjyGrxdbX0zFX1KTY6qf9WpvGdMhxzW/X4hnKRPhfN8KKFA7jDy2PcHvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=begault.net;
	spf=pass smtp.mailfrom=begault.net;
	dkim=pass header.d=begault.net header.i=@begault.net header.a=rsa-sha256 header.s=amsx header.b=JSfPe9Jk;
	arc=none smtp.remote-ip=51.158.144.192
Received: from amsx.begault.net (amsx.begault.net [51.158.144.192])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38EEA606A322;
	Tue, 15 Dec 2026 19:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EEA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=begault.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=begault.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=begault.net header.i=@begault.net header.a=rsa-sha256 header.s=amsx header.b=JSfPe9Jk
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=begault.net; s=amsx;
	t=1797362619; bh=g8UzGnAqd9irlANNr4HbNfcuxVY1EBjEJLIL2CaFrmM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=JSfPe9JkVuUtcWv7tCN8UDcC3I4U5ARR25GEJ91sfskKgTD4r8Y+NdLr3lnWQyYw7
	 pf/iwc9ZMIEV4K0TfwUFjpX1IjqcsPEPmj0Tr3fdFjhAAm5R6D3CAF819ni8lNEYZL
	 T90SFciLqqcLXzWChz/ka8u/KZzgowNvKIL+WKzMT0p8CoczWsrAgF1bIWE/pLWA5w
	 EXLEEiKAeloOtaZ49xMNNEgUxc53v/R/dLm/lSQkrJ7P+IXxQUt2a2DSG0kLAxNoxL
	 kslRhh6IiN32Izt8MfpJVr31MMx4tB4JFLJsBcRSPix/eyJkZgN6lynxMPHWSmaTfh
	 lARGCgb5sa4IQ==
Received: from masterng.begault.net (unknown [IPv6:2a01:e0a:1011:7970::2])
	by amsx.begault.net (Postfix) with ESMTPS id 1B11676CDE;
	Tue, 15 Dec 2026 20:23:39 +0100 (CET)
Received: from [IPV6:2a01:e0a:1011:7971:726d:4cae:67b2:2898] (unknown [IPv6:2a01:e0a:1011:7971:726d:4cae:67b2:2898])
	by masterng.begault.net (Postfix) with ESMTPSA id DBC13116AB9D;
	Tue, 15 Dec 2026 20:23:37 +0100 (CET)
Message-ID: <cca2b4cf-0ceb-41e1-8f5f-844707584ddf@begault.net>
Date: Tue, 15 Dec 2026 20:23:35 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] Bluetooth: btusb: Fix broken HFP over HCI data
 path for Intel controllers
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 Kiran K <kiran.k@intel.com>,
 Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
 Marton Toth <marton@martontoth.dev>, Jens <kessmeier@t-online.de>,
 1157570@bugs.debian.org, Salvatore Bonaccorso <carnil@debian.org>
References: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
Content-Language: en-US
From: Luc Begault <luc@begault.net>
In-Reply-To: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at masterng
X-Virus-Status: Clean

Tested-by: Luc Bégault <luc@begault.net>

Tested on 7.3.7 with Intel 8087:0a2b : HFP works

Le 14/12/2026 à  04:59 , Zijun Hu a écrit :
> This patch series fixes the regression that HFP over HCI data path is
> broken for the Intel btusb controllers with the VID:PID below:
> 
>    8087:0aa7
>    8087:0a2b
> 
> Fix by introducing HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE and applying
> it to these Intel controllers.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> ---
> Changes in v2:
> - Only set the quirk for the reported Intel controllers (Luiz)
> - Link to v1: https://patch.msgid.link/20261210-fix_hfp-v1-0-b1abf827d314@oss.qualcomm.com
> 
> ---
> Zijun Hu (2):
>        Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
>        Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
> 
>   drivers/bluetooth/btusb_main.c |  8 +++++++-
>   include/net/bluetooth/hci.h    | 12 ++++++++++++
>   net/bluetooth/hci_conn.c       | 10 +++++++---
>   3 files changed, 26 insertions(+), 4 deletions(-)
> ---
> base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
> change-id: 20261209-fix_hfp-d94dbcd06d81
> 
> Best regards,
> --
> Zijun Hu <zijun.hu@oss.qualcomm.com>
> 
> 
Thanks a lot everyone.
Luc.
