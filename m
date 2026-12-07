Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667213;
	b=nbbaIpCVp16V7H7d2G3O3GtMS0aq5VMZr6YKAmvzSMePEXTgOOAtOxqcAdjsFMyv2iP9
	 mBxvNbDV9ehnj1PMFDwx+XNBT+UjyuQzd7X98YripjnclMuId11XQblsgf7mAb74DkNtx
	 jSz2NcQ6EZ6X/nbStMTnDHm3P7pb2/arI2hbWtkzH0XMwtctGfuYD6wLiL3lm1X93qKNK
	 1xflqgMyO1hc4qVe2BFtC2XD/9pvmO4XvaBaRJeFpt2UcwYEhWEs+PKLm7aOvO6ufvxor
	 kHXkt7G0ZT+a2I4EuFa8xPNDwHzW+bCFvxxTZ/aYnjsS7T1+IQz2+88JKM9XAv8tA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667213;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eP6SKR3wQqCbVfN57QE0UoDY088fTXpN1IBYLSHtwco=;
	b=nCEwLu6nTWuGtMSZa8tGmuEeBTP3DAYFclCzUi50+cp+YVeYeTZ3l1d3wrDoPUx5GnND
	 iASxL2zGYoL7kCDeD4wD1igdSDmJSQ/N7/WaodVHv5ig1HXf7LwMjj+Et/zWbVlxxm3uy
	 mW7omVRR59/40kcAv1r+SobrCvfsHHvowwsrTUk8JjAw+FHRDn9DstGETTQQRID/+KBqO
	 pCbkSWCpJ1zVSiOWXHxR/Vt+BXfacU+PnzywM9kC+fpIyoTtcaDI50RlRGjBRpAkwxsrK
	 ic3pIs9Btrk0tEX54zLLtM/jxiLtxJPTAGGiZGL8ZGCQ3fo87HRPdPzVD7EinEs2xKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9ZxyPB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB78606A333;
	Mon,  7 Dec 2026 18:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9ZxyPB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E24A1F00936;
	Mon,  7 Dec 2026 18:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667212;
	bh=eP6SKR3wQqCbVfN57QE0UoDY088fTXpN1IBYLSHtwco=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z9ZxyPB+yx9vI4MsPJwAHEH/6Eg0H8Ha1MO8e04FXhpz4wrd74aJTb90alP9t6qXi
	 +DH37b48bBKw/moaNubs28TzLkPN3OdCa8Pn9aczN4XQZdiYt83FkqPyfKSKrZUC5d
	 SP1qIDq0QNscqlrkSKNLK70JaGPwPgole2K7vHmK49veqJ1IZIC7/hoJwk/G+IshGs
	 NuXlwUlechX5KwcFJDkNnLGsQz2vffBtmKjUrGhvEGravbJ+YKQ432yb9kfgU4ujmr
	 1oY5cNgkEKXgw8zOIYBcVLxPyC7t5vD4XD1SFwBSaLvV9E+dsLQioA2DSHB1EhSR8X
	 XBSXnqn11e3tQ==
Message-ID: <6793d96c-ba37-4bbc-aebf-5675866c1225@kernel.org>
Date: Mon, 7 Dec 2026 19:13:29 +0100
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
Subject: Re: [PATCH 09/10] Bluetooth: hci_bcm: Avoid dereferencing freed
 device in bcm_device_exists()
To: Lee Jones <lee@kernel.org>, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>,
 linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207154915.2417-1-lee@kernel.org>
 <20261207154915.2417-10-lee@kernel.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207154915.2417-10-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 16:48, Lee Jones wrote:
> bcm_device_exists() is used to verify whether a cached bcm_device
> pointer is still present on bcm_device_list after platform or ACPI
> unbinding.  However, with CONFIG_PM enabled, it dereferences device->hu
> before scanning the list, causing a use-after-free whenever the
> underlying bcm_device has already been removed and freed.
> 
> Pass the live struct hci_uart pointer into bcm_device_exists() and check
> hu->serdev directly without dereferencing the untrusted device pointer.
> 
> Fixes: 8a92056837fd ("Bluetooth: hci_bcm: Add (runtime)pm support to the serdev driver")
> Closes: https://sashiko.dev/#/bug/linux-047cc845-677e-473e-b1b6-9fc628888239
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  drivers/bluetooth/hci_bcm.c | 22 +++++++++++++---------
>  1 file changed, 13 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/bluetooth/hci_bcm.c b/drivers/bluetooth/hci_bcm.c
> index 1f62a8c2fb38..bd523eaa8053 100644
> --- a/drivers/bluetooth/hci_bcm.c
> +++ b/drivers/bluetooth/hci_bcm.c
> @@ -226,13 +226,16 @@ static int bcm_set_baudrate(struct hci_uart *hu, unsigned int speed)
>  }
>  
>  /* bcm_device_exists should be protected by bcm_device_lock */
> -static bool bcm_device_exists(struct bcm_device *device)
> +static bool bcm_device_exists(struct hci_uart *hu, struct bcm_device *device)
>  {
>  	struct list_head *p;
>  
> +	if (!device)
> +		return false;
> +
>  #ifdef CONFIG_PM
>  	/* Devices using serdev always exist */
> -	if (device && device->hu && device->hu->serdev)
> +	if (hu && hu->serdev)
>  		return true;
>  #endif
>  
> @@ -331,13 +334,14 @@ static irqreturn_t bcm_host_wake(int irq, void *data)
>  	return IRQ_HANDLED;
>  }
>  
> -static int bcm_request_irq(struct bcm_data *bcm)
> +static int bcm_request_irq(struct hci_uart *hu)
>  {
> +	struct bcm_data *bcm = hu->priv;
>  	struct bcm_device *bdev = bcm->dev;
>  	int err;
>  
>  	mutex_lock(&bcm_device_lock);
> -	if (!bcm_device_exists(bdev)) {
> +	if (!bcm_device_exists(hu, bdev)) {
>  		err = -ENODEV;
>  		goto unlock;
>  	}
> @@ -410,7 +414,7 @@ static int bcm_setup_sleep(struct hci_uart *hu)
>  	return 0;
>  }
>  #else
> -static inline int bcm_request_irq(struct bcm_data *bcm) { return 0; }
> +static inline int bcm_request_irq(struct hci_uart *hu) { return 0; }
>  static inline int bcm_setup_sleep(struct hci_uart *hu) { return 0; }
>  #endif
>  
> @@ -536,7 +540,7 @@ static int bcm_close(struct hci_uart *hu)
>  
>  	if (hu->serdev) {
>  		bdev = serdev_device_get_drvdata(hu->serdev);
> -	} else if (bcm_device_exists(bcm->dev)) {
> +	} else if (bcm_device_exists(hu, bcm->dev)) {
>  		bdev = bcm->dev;
>  #ifdef CONFIG_PM
>  		bdev->hu = NULL;
> @@ -654,7 +658,7 @@ static int bcm_setup(struct hci_uart *hu)
>  	if (hci_test_quirk(hu->hdev, HCI_QUIRK_INVALID_BDADDR))
>  		hci_set_quirk(hu->hdev, HCI_QUIRK_USE_BDADDR_PROPERTY);
>  
> -	if (!bcm_request_irq(bcm))
> +	if (!bcm_request_irq(hu))
>  		err = bcm_setup_sleep(hu);
>  
>  	return err;
> @@ -716,7 +720,7 @@ static int bcm_recv(struct hci_uart *hu, const void *data, int count)
>  	} else if (!bcm->rx_skb) {
>  		/* Delay auto-suspend when receiving completed packet */
>  		mutex_lock(&bcm_device_lock);
> -		if (bcm->dev && bcm_device_exists(bcm->dev)) {
> +		if (bcm_device_exists(hu, bcm->dev)) {
>  			pm_runtime_get(bcm->dev->dev);
>  			pm_runtime_put_autosuspend(bcm->dev->dev);
>  		}
> @@ -747,7 +751,7 @@ static struct sk_buff *bcm_dequeue(struct hci_uart *hu)
>  
>  	mutex_lock(&bcm_device_lock);
>  
> -	if (bcm_device_exists(bcm->dev)) {
> +	if (bcm_device_exists(hu, bcm->dev)) {
>  		bdev = bcm->dev;
>  		pm_runtime_get_sync(bdev->dev);
>  		/* Shall be resumed here */

