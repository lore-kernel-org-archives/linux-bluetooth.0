Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240605;
	b=xwLUcjFysyH1cDxznbHppQWO4Pq4fG7WO8zF0X06dZFjqYQ6C7HZ/7ZEj+pjIdgXhqWv
	 MguM3hNrjACUmvsge8gjzm+jztIRECvnGiT0gaijduGEzUFGESgSupIiXcANVx0h1vWOp
	 kQeI90uWsojNIbMRKNS7gZd2+br75KzC269UJwzt9pKsXmU/+6gTMRn+mwflVdVThPfcy
	 QOuRG5InkyTD/FOTl69ueR3ieE4+lG5hfays333l5/x2I65bL+GUjcw92WmLEb/6zzy1/
	 IQAnDqteiaf5etdPCaiqI25CzB8khE2EOatRkHba4fl3ahWpyr0i3J49T+4i0H+ZnWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240605;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7BtppbiJGRTJIePVankHXGfVG7NJGu35IuvC1own3lY=;
	b=qqTEvWbf0nqHHuVWxaS1HpsNOMnQjCv/pGi8GIKWcATulSn68iW6a7D/JlYeAniLH3MH
	 kS5deE7vTNtZJ+PPojPPlTQaCxeZQKqyPTc/K9+6S/KK9ktztP+/xYQnTfTblLVZULGf7
	 ZF/ZtV3muN14uVbPRpwPtFy74Gj/wvh2A6Viz7Qg3d2vIhgrmsrmN7TfCFl2XpNW1JOR7
	 //0E4wzsM33V9y3OonCuvRySmjtLs/AyS0317TDc6sQXR7+KV3idTvuTMZCkLZfEDnHnm
	 7gMWEqujwsHPf/qSNvy24lYGYNqLr2MuFvZHq4wIMu6YzQDQTajZ+B8jyXvNFtCoHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXNhaMKN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9EE91606A32E;
	Mon, 14 Dec 2026 09:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXNhaMKN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A8C2A1F00936;
	Mon, 14 Dec 2026 09:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240605;
	bh=7BtppbiJGRTJIePVankHXGfVG7NJGu35IuvC1own3lY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NXNhaMKNY3e2ctpPuvvbXOBEOz/g8FyjDmkJk5UgCVZbnn8k47XZM+4oNL0OSICXt
	 kvANbBLvQswQe9d31iCrLqE6SuJVVKchlqpJzcxgsEZlJT4qgUHW9GAd0IRpGoh2Uj
	 trTgwpFc+FJnQGVU6DOManyKrGBigWVux8IT0jjhQZ9cEVLY3/0O9/yFREOjPH0aK1
	 xPa0w/CluCwU2/vhdn7M+4xoj60ufn8+RwRbEC7+c3FgPqtnqtFBVhpTwOUuE0x8BA
	 i2lrMhVNPVdHgVgu8MHdRDMohCTlRm/uotJkIiBU4C92k8LfHuDJUaTWc9f04uRVh7
	 PD+DvxNgOV6lw==
Date: Mon, 14 Dec 2026 10:30:01 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Timo =?utf-8?B?S8O2bm5lY2tl?= <mo@mowerk.net>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor
 event
Message-ID: <dkxwjctfmndb6pvksqvd7jmadmai7fgnq5bmtfvwe3u5giung2@6rgf4m3ed47a>
References: <20261212220803.571116-1-mo@mowerk.net>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212220803.571116-1-mo@mowerk.net>

On Sat, Dec 12, 2026 at 11:08:03PM +0100, Timo Könnecke wrote:
> On a WCN3950 (F(x)tec Pro1-X, SM6115) the firmware download after the
> baudrate change fails now and then:
> 
>   Bluetooth: hci0: QCA TLV response size mismatch
>   Bluetooth: hci0: QCA Failed to request file: qca/cmbtfw12.tlv (-84)
> 
> It happened in 5 of 9 boots that downloaded the firmware, and in 2 of 6
> Bluetooth off/on cycles with a series that downloads it at every power
> on. The controller answers the baudrate change command with a vendor
> event. qca_set_speed() waits for that event and drops it only on some
> SoCs; on the WCN3950 it arrives late and is taken as the response to
> the last firmware segment.
> 
> Handle the WCN3950 like the WCN3990: drop the event in qca_recv_event()
> and wait for it in qca_set_speed().
> 
> With the change, qca_set_speed() waits up to 100 ms for this event
> and fails with "Failed to change controller baudrate" (-ETIMEDOUT) if
> it does not come. In 20 of 20 Bluetooth power-ons, each with a
> firmware download at 3.2 Mbaud, it never timed out and no download
> failed, so the controller sends the event every time. Earlier runs
> gave 10 of 10 off/on cycles, and 10 of 10 again after a reboot.
> 
> The problem was found and this change written with the help of an AI
> coding assistant (Claude). I read the change back; it was tested on
> my device.
> 
> Fixes: d5712c511cb3 ("Bluetooth: qca: add WCN3950 support")
> Signed-off-by: Timo Könnecke <mo@mowerk.net>

Something's wrong with this patch, the divider is missing?

Bart

> Shuai Zhang posted the same change for the WCN3988:
> https://lore.kernel.org/all/20261104095026.3414666-1-shuai.zhang@oss.qualcomm.com/
> The two patches touch neighbouring lines.
> 
> Testing was done on a 7.4-rc5 based tree with the same two case lines
> added; there the lists held WCN3988 (Shuai Zhang's patch) and WCN3990.
> On bluetooth-next the patch was compile-tested (arm64, clang 23.1.5,
> W=1, no warnings) but not run.
> 
> Disclosure: LLMGD-2 · origin O0 (an LLM assistant found the bug, wrote the fix and the commit message and ran the device tests during the author's Pro1-X port; author read it back and attests the test; not shown understood)
> LLMGD: v0.3; assurance=A2; flags=T,R; origin={O0:.75,O1:.25}; origin_headline=O0; scope=linux@bluetooth-next:683a8aa7362c,code+messages; graded-by=claude-opus-5-5; retrieval=author-side
> 
>  drivers/bluetooth/hci_qca.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index f695fe3..7b4a5ac 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -1531,6 +1531,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
>  		}
>  
>  		switch (soc_type) {
> +		case QCA_WCN3950:
>  		case QCA_WCN3990:
>  		case QCA_WCN6750:
>  		case QCA_WCN6855:
> @@ -1570,6 +1571,7 @@ error:
>  		}
>  
>  		switch (soc_type) {
> +		case QCA_WCN3950:
>  		case QCA_WCN3990:
>  		case QCA_WCN6750:
>  		case QCA_WCN6855:
> 
> base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
> -- 
> 2.56.0
