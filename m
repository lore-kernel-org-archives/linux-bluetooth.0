Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896974;
	b=cMJoYnEWu8Euo9NOXDIXX6N0TZw6TGzW2Hybx4mT/Tg1qH1oWMTfMfYjbKpqBqQCtQfR
	 M3tPmHgGiWbDfmUXxENsh0JXkHhBdQFX6O/PZwmxtcBkEDkArPoaLLLRDOpCR9exEZPQC
	 U8Kw9T+s3pQr3a21se6WjOts9U7xa4ZyNt+f74mR8uZePlwwVRtFfPe8CWrQtUmA5qmxN
	 C9RCLqWH6ZfHpoSI+3N9QSMlnKHjPdQq0cYp4o8eeLssq5r06GcpiqDCo9NytfXctkC6X
	 xzHK4OwfWXB1rKI0KfVuKcoVJiIOBPeiXaJzw92NtQku2ivXlOnneD27jDR/dTHsNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896974;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YhwOZut4I6ezWSOigKNpgb/dp5is9AuqkpVCLXj5p4o=;
	b=PHwckCLqIBfojg9DZgcZa7pmX8Kjeq9pHn+c3xFqr8P7baI1Bl1vxLh5Rv9RhQIR+kOm
	 0TPx66MgGJ25Oe6P1g6RtAFAK5OAybIYow6WyN9u7dHXk+qu/RbGA8jlOcW/11qmsQZfm
	 FRcWndzm/hzNKtqMWg7eNCOR0q8lhr3YcE0Ti4O41WDMDeqBS4lXAKVd/KYowV47MWPWq
	 J0EARUnYaoXuNpxH72qaEpg0VeoAoUH/leNu5HaNDQyYk1SI6tzsRTG3G+lUVf/KrNMkR
	 ayW51I7NMdl/DlnnU1MYoYE06dH5gC4U3vXN1BH7nBRvKCOovJFcs6o/Z2bpLyjIBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVzacVFu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE03606A31F;
	Sat,  2 Jan 2027 13:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVzacVFu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AD31F000C4;
	Sat,  2 Jan 2027 13:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896973;
	bh=YhwOZut4I6ezWSOigKNpgb/dp5is9AuqkpVCLXj5p4o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=WVzacVFu6Yiiaw7nccvIHPvP5eOzLg5PblAkLLTcU0VUwL4jrAzCp0KfxnNUD+kve
	 hR7JTsaiywfscJs3GCPvSjIkMIcvFhCrd4k7sMSQXuxC81SqRYA1rlPuzz2Zih/5rZ
	 uJ4n2qK1c38MN1w5fBwFz3r6kuWDo5LC1v5apJYfrsi16yly/W3o4UtbQ/0uKMMs7c
	 cH4mpvjHgMW+qx2/AjNaTgWalJfW5zyvWLIlHOVnxTkZdKW1xpqaMpsiaKZitXlA2F
	 2cnnD38+cMbxR/CVlNgY0CtsnY+CuFPGyGTLK1x4mR9czE69S9UXTlULNsNajsKgxW
	 V7e+wQBeTW9/g==
Message-ID: <4120bb28-3eed-4cf1-8947-d8bbf07c855b@kernel.org>
Date: Sat, 2 Jan 2027 14:36:10 +0100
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
Subject: Re: [PATCH 2/2] Bluetooth: hci_bcm4377: add ack mechanism for
 sleeping
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-bluetooth@vger.kernel.org
References: <20270102103644.350119-1-anisse@astier.eu>
 <20270102103644.350119-3-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20270102103644.350119-3-anisse@astier.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 02.01.27 11:36, Anisse Astier wrote:
> This fixes a race on wakeup, which is easier to reproduce when using
> deeper PCIe ASPM powersave. Its symptom is that bluetooth becomes
> unfunctionnal after a resume (until next suspend), and the following
> message in dmesg:
> 
>    Bluetooth: hci0: command 0x0c01 tx timeout
>    Bluetooth: hci0: Opcode 0x0c01 failed: -110
> 
> The observed race seems to be the following: in bcm4377_resume,
> UNQUIESCE is written to bar0 SLEEP_CONTROL, then we get a call tree of:
> hci_resume_dev() > hci_resume_sync() > hci_set_event_mask_sync() -> ...
> post work, then workqueue thread continues
> ... -> bcm4377_hci_send_frame() -> bcm4377_enqueue()
> and the latter writes AWAKE to the same bar0 SLEEP_CONTROL register, a
> few us later. Adding an msleep works around the race.
> 
> After some debugging on the unused peripheral info, a field seems to be
> used to signal the readiness/sleep status of the device.
> 
> An IRQ is also sent when this happen. Use this field to synchronize
> resume and suspend device sleep status, which fixes the race.
> 
> Using the debugging present in this commit, interrupts can be observed,
> but no sleep_status change while: (dis)connecting headphones, playing
> audio over bluetooth, sending play/pause commands, turning `bluetoothctl
> power` off/on and BLE scanning. It reinforces the diagnosis that this
> field is for {,UN}QUIESCE command synchronization.
> 
> Tested on J293 laptop / BCM4378 hardware.
> 
> Signed-off-by: Anisse Astier <anisse@astier.eu>
> ---
>   drivers/bluetooth/hci_bcm4377.c | 68 ++++++++++++++++++++++++++-------
>   1 file changed, 55 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
> index 6a7d117cf23e..7d9c07765fec 100644
> --- a/drivers/bluetooth/hci_bcm4377.c
> +++ b/drivers/bluetooth/hci_bcm4377.c
> @@ -36,6 +36,7 @@ enum bcm4377_chip {
>   
>   #define BCM4377_TIMEOUT msecs_to_jiffies(1000)
>   #define BCM4377_BOOT_TIMEOUT msecs_to_jiffies(5000)
> +#define BCM4377_SLEEP_TIMEOUT msecs_to_jiffies(200)

Are the 200 msec an educated guess here? IIRC we had to increase the 
other timeouts for some of the hardware variants compared to M1 because 
that chip's firmware seems to be much faster for some reason.
Might be good to test this on the four(?) generations the driver 
supports and/or bump the timeout a bit just to be sure.

Either way,

Reviewed-by: Sven Peter <sven@kernel.org>



Sven
