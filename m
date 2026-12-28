Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443178;
	b=y3uaX22JG35MV9AE15M15o9oxwVyDL91aWMAMAPZi5JJq2c/T0YxlR/kx8+w6tkwxfZN
	 7czRP7gLc/Hu5SdreYxNLkRvrq+51JWEdPZjmMbib9o+QvvcXO2tBlireptkgX399W7nh
	 oBsPKlsLjY/2/HEgTQaUqAxMBYzTY/kicqHFBkvveRockAcMhH6JeRXhAf7XaJ8mnmSSG
	 b0rGCygU2AgBvvLXn9YurhvpS96U5bR54fLv6YbKcp7w1paZHblrRcqZAcO7nFJ1dfXu7
	 lM+rslHr0tTz5n2rI//OJwi4gDSUtul7VTZsxrycxCyfNRkkCwprMy1rmZu6dQzh95w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443178;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=fhTz8jK1w3udlRJUpajDhXuRrT6CQcbJW/UGuBN+SH8=;
	b=H2r/VV9PLzdZAlFFKg5hrpO+xkckFwmKmS7u/eEmM5B++Y/uaVJSPFh4cF+8ITz19xnW
	 Dzq8WiwrlDNaY2s2XgnuBGJJ9moiZOPcWTab50s3OpmdroM3gHY/b8idBfvW8dCrrwmhB
	 MT/wnr2dgjirSNDPUgGnT/FffdEkXa1mnnE3KYkJ7HcSsLAifE7/XLxjZfQ/2HsjNsGow
	 /kOlBX0LPQOtsXVhq6f6JYL7UElJetKziR7ofog/hLzezAGPmGJ8/CXuCkSd7T+D1Dl4V
	 nxa+IyCwXmJMEjcihLZNhqWkZ6huU+3lAlTqdMbsILokMEO1/GcoJC+a1OWjP3KE3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=MtwNOlD6;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F869606A682
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 07:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F869606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=MtwNOlD6
DKIM2-Signature:  i=1; m=1; t=1798443175;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:dXFkeu8gLEMklcjzjOq2TkfUKaeR
   uwb+3JXmjec8Dqi6bQJAOTnn4QxGODPAr8PmUg0fsWQw+B7H+icXly4gKzJjKSX70X8bHnHfB+C
   teW7VWfSYDd7yq+DVGdwa3weygm586obmW+VWRI1aDQWM5gtlqLz9JXEEqPw6IEF95xSWHt8UdB
   sPb3Ju3aFmqNasmpHwKbKsUmvm/pO17KWSRBaRAGCkkwTN1b3HgTBztEDh8UdtQ86PErhyJGxg3
   XUtLrv69MmLLajmCb20bUA+rSmAQmNCJoxk17/QLZ6ofkmb1XqlE4rmZ7TEYSblZejLVJDM/Pjm
   ThPOvATzPmFjfA==;
Message-Instance:  m=1;
 h=sha256:
   phLjUUsxOJZeFWZjrAybLXAQd0wKAtwaBKtKfv0qF8k=:
   0qgmmsFqWqf0/P56WBM85Kg7Gbmk0j42/w4P0KBA1FI=,
  sha512:
   O/Vepd9ejve8LR9P6cX4CDT+s4i5XaLMqC6767+uLtBMP8XZyG4IFmVsoppSpWO1JSJ+MnmRErvZmn1ZlGS9Hw==:
   4TjtCAu5X0YAwMUuYkuemvaUnTXjPWQlC4Fn9FXh1QoZl5HwPzyhxMZVfxQyt+Ei85kvn+K5HHLPFMuF8dgUEA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798443165; x=1799047965; i=markus.elfring@web.de;
	bh=fhTz8jK1w3udlRJUpajDhXuRrT6CQcbJW/UGuBN+SH8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=MtwNOlD6kOMDYyLAsTX1uL8VW3wc47G3U1GwKCt84gJCd1K4VttPqrLamucM28jW
	 NZ82AgLjEW03iTM45CYKVjwBURbvkn6ob+rgkB4VCBcs0PZgV2HjxQZcbzp/TpiQc
	 HkdOEGXK7425Cu6Z2FmFmj3PRvKEqn+NVxr/opRCyBdZG+gitdrIZPZYj4AAmijlE
	 qkcqSZlHNkCDGYjfwImi0rL/mH5wwW9SpdPi7JmBDzPL4W0qndGBmxSTtQTERmiwm
	 FGGQNwWdQRBw5XUdVQa3OLR2k+Sb95PqjmfWzaAfcXBS8dFR8D5nlDFLZ56w2MPf8
	 VOC/mKl591UFii8XyQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M8T7K-1xdfMz2l9s-002IDt; Mon, 28
 Dec 2026 08:32:45 +0100
Message-ID: <c1795c56-2ad8-4ef2-b197-cdfa4eaf93b6@web.de>
Date: Mon, 28 Dec 2026 08:32:43 +0100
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
To: Zijun Hu <zijun.hu@oss.qualcomm.com>, linux-bluetooth@vger.kernel.org,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>
Cc: Zijun Hu <zijun_hu@icloud.com>, LKML <linux-kernel@vger.kernel.org>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
References: <20261227-btusb_memdump-v1-1-52cb5329ed32@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] Bluetooth: btusb_qcom: Implement and apply
 driver-local devcoredump
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261227-btusb_memdump-v1-1-52cb5329ed32@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:bqNjziNwooppjC2TiPhZj2pgjwHvB5bxBDPGfg7EXFPQ3+v2OgR
 h5wPOKYr1UDXZpASIy0geeH7Ad5I+pjbLJzDK1WpLWEw6WCwv6DnKUXummm5efadSuF8iac
 MtOzQY8FYS9xKT2hNY20AzQ0YNDZlIHuITtqH/OcOY30UyaJAHSQvLA0ebvtQuMb0/SGZQx
 UjXSZ3jlYgDYEY7EyEhUQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rgKWTEnEljA=;Ad8Ak0hN6hds5CfU9R9aDqb/Tjk
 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
 /o0=

=E2=80=A6
> +++ b/drivers/bluetooth/btusb_qcom.c
=E2=80=A6
> +static int qhci_devcd_append(struct hci_dev *hdev, struct sk_buff *skb)
> +{
> +	struct btqcom_data *qbt_data =3D hci_get_priv(hdev);
> +	struct qhci_devcd *qcd =3D &qbt_data->devcd;
> +	int ret =3D 0;
> +
> +	mutex_lock(&qcd->lock);
=E2=80=A6
> +out_unlock:
> 	+	mutex_unlock(&qcd->lock);
> +	kfree_skb(skb);
> +	return ret;
> +}
=E2=80=A6

Would you become interested to apply a statement like =E2=80=9Cguard(mutex=
)(&qcd->lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
