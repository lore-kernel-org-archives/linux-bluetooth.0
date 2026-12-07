Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642282;
	b=wKct5v8DDo0TmiKj2ntPeMwJaam7lNCW2OiHDXOB2Ho/s2Rn4iqhhTMEP0k7UWwQsH/o
	 032N2GtEItwq+CfyV2T20rYgqqe6pQKG/6VJ0RC7tDkdzkq7dTRzhu+DpBWOn+fJivK8d
	 p/B7mTUOCaeOACnk/aKCqUVeOkXARR48gPZiDVVF4WmSsPi8hxlxxpycQr3pXLdmPMG4U
	 XSROgO+d9SkijP1DjmNFb9y8XgKqoKTIoiURTCwAwef8/SfbApNxCmXg0jaUyLZgl8HX+
	 BcCtDrrscBE3zvU20dJQdaOzg/oRbm3/kTzX7VOIWHskoU0s4eBzNAQvdgyEO+H2b+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642282;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wOnzINCTZATItCoazs6dDus9vo6HQuPlUxKU/bLAcM8=;
	b=V3ylN2vMXE3o5arUibrif3q/VBWmoUzrW7v7oSmdW+IqyCJvECPDMCppulDtrI1X/KCU
	 nF3FsGg+C8I3VyYNlrQXXAzhX9mgccpGDXnTJSBBlrZH/xYJ2NxrSg0Txr7Z5zun05sH9
	 KRWVZXu1YetEK67Zn0maSNwpR0MS6BPQRpYnAJCVhqyyltOasIVeOcNAqPj1KdR3CMPdA
	 rxL62ri2TBQi46t1oK7NZjMJBAZ/KxGrNXBrM7oxXhrOs+0TFVkUSQ4b+zkWpRmuWG1kq
	 SbyYzMI7nV9++EXzSrUmbwoPUb5EYCS+hJn+vrzjOmUixQU/lJwFXUa4qjjkVv3d5vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERyoRpXC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30B0606A31F;
	Mon,  7 Dec 2026 11:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERyoRpXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943161F00A07;
	Mon,  7 Dec 2026 11:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642281;
	bh=wOnzINCTZATItCoazs6dDus9vo6HQuPlUxKU/bLAcM8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ERyoRpXCCcuTeEYWocQQ2ZbVGQegybGOMX5dJEjAZ1XNovrx1fca3VJxfGmUjk1e2
	 8zbTLYNf+Q+DdNuDtKJcB0FrpjXxEsIq7CSq/95AcQZmvYuIQCFb2Pl7XARr2iORyb
	 GyDz7usIWqgYJC4gmuOuTeX3374oUw08jI39YxwSJGbz+Ii8XJDknjpht848azvGNg
	 98PvdW0a8O8QHsvqsntBtOwRzuax4TEIHG48ETAc6vgRTNHXeAzP1sVLKCOP9Jw/Rp
	 VGkqrO0oFboT003J3oTJ+lAujQ3ZzIdDxoxyXywGGGIXMrsmh3zDY4ysw7Yqng+NFH
	 4AM6mGlZyZBPw==
Message-ID: <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
Date: Mon, 7 Dec 2026 12:17:58 +0100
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
Subject: Re: [RFC PATCH] Bluetooth: btusb: Try the device lock when the CSR
 quirk re-enables autosuspend
To: Praneeth Balasubramanian <praneethb2002@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-usb <linux-usb@vger.kernel.org>
References: <20261204185010.1687331-1-praneethb2002@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261204185010.1687331-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 4-Dec-26 19:50, Praneeth Balasubramanian wrote:
> btusb_setup_csr() ends its workaround for fake CSR controllers by
> calling usb_enable_autosuspend() when btusb was loaded with
> enable_autosuspend. usb_enable_autosuspend() changes the policy that
> user space sets through power/control, and its kernel-doc says that the
> caller must hold the udev device lock, which serializes it with writes
> to power/control. btusb_setup_csr() runs from the HCI power-on work
> without that lock.
> 
> A plain usb_lock_device() would deadlock: USB interface drivers are
> unbound with the parent device locked, and btusb_disconnect() ->
> hci_unregister_dev() waits for the power-on work with
> disable_work_sync(). So take the lock with usb_trylock_device(). If it
> is busy, which mostly means that the device is going away, leave
> autosuspend off and warn; it can still be enabled through power/control.
> 
> pm_runtime_allow() and pm_runtime_forbid(), which the workaround calls
> before, have no such requirement and are left as they are.
> 
> The missing lock was found by a static check that turns the locking rule
> in a function's comment into a Clang context-analysis requirement on its
> callers.
> 
> Fixes: 0671c0662383 ("Bluetooth: btusb: Add workaround for remote-wakeup issues with Barrot 8041a02 fake CSR controllers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
> ---
> 
> Notes:
>     This was found by a compiler-based check, part of research at UCSB SecLab.
>     The locking rule stated in the kernel-doc comment of the called function
>     was turned into a Clang context-analysis requirement (__must_hold) on that
>     function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
>     caller. An LLM was used only to turn the comment into a machine-readable
>     rule; the report itself comes from the compiler. The patch and changelog
>     were drafted with Claude Opus 5.5. I reviewed the patch and take
>     responsibility for it.
>     
>     Testing: builds without new warnings with W=1 (x86_64, clang 23,
>     allmodconfig). Not runtime-tested; I do not have this hardware, and I
>     have not observed the race myself.

Please stop wasting people's time with tools generated bug reports where
you do not really understand the problem.

First properly analyse the problem *yourself* and then explain why this
is a real problem. Instead of relying on maintainers to do this for you.

Congrats you just wasted 30 minutes of my valuable time with a nonsense patch:

usb_enable_autosuspend() is just a wrapper for pm_runtime_allow(&data->udev->dev);
something which the btusb_setup_csr() function already does a few lines
up without locking and you are not fixing the locking there.

More over you claim this is to fix against a race of writing a device's
"power/control" sysfs file, but all the handler for that does is call
pm_runtime_allow() and pm_runtime_forbid() just like setup_csr() does
here and pm_runtime_allow() and pm_runtime_forbid() both take:

spin_lock_irq(&dev->power.lock);

as first thing so they cannot race against each other in a meaningful
way.

drivers/base/power/sysfs.c: control_store() does take the device lock
I guess this is to avoid racing against a driver's probe() function but
other then that there is no need for the device lock at all since
pm_runtime_allow() and pm_runtime_forbid() already do their own locking.

Arguably the whole comment on usb_enable_autosuspend() needing to lock
the device is bogus and should be removed.

Regards,

Hans



> 
>  drivers/bluetooth/btusb_main.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
> index 95398e2ca098..d1d4b9a70606 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -2838,9 +2838,19 @@ static int btusb_setup_csr(struct hci_dev *hdev)
>  
>  		device_set_wakeup_capable(&data->udev->dev, false);
>  
> -		/* Re-enable autosuspend if this was requested */
> -		if (enable_autosuspend)
> -			usb_enable_autosuspend(data->udev);
> +		/*
> +		 * Re-enable autosuspend if this was requested. This needs the
> +		 * device lock, but btusb_disconnect() holds it while it waits
> +		 * for the power-on work that runs this setup, so only try it.
> +		 */
> +		if (enable_autosuspend) {
> +			if (usb_trylock_device(data->udev)) {
> +				usb_enable_autosuspend(data->udev);
> +				usb_unlock_device(data->udev);
> +			} else {
> +				bt_dev_warn(hdev, "CSR: Couldn't re-enable autosuspend");
> +			}
> +		}
>  	}
>  
>  	kfree_skb(skb);

