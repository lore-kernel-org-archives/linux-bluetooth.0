Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358208;
	b=ZMI/HmXn4dGYB59kxPLVdRXBm7WA3eUFQCk5cz9tKOhPxROc6CI0Cqlez1wp3faTSgf7
	 2hQxhJoDNR74EVoWq1nycCJi47x14a61JVTUSiO53OUhnZX31J1bDPUIeebkU+pCbm4Z9
	 93ktXLryC5QtNpoOKTlv2oMo5UVs6f2GAc4XE920rBuangid1UGdxukStxWNwZDO9wJ8J
	 PHxUKlARGk7Gz16LrnmIRCmXHgQPTOEBni7YVRLNg41We9Y+aV6HcbdbU0BZsTKq5AWTh
	 w83w4PiGcf4FYZQxg6z8R+C9Qxd6FTYsbVTxwtR4WMj0QpV13Du2WI7dKjBHY/YMLvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=l45++1VEm1p5RVsBdODD2IUVxyL7VJvBvYyheovUnGE=;
	b=TwTeQwvo6+4FtrKtk83jWwwJNechX2TiV8ZBJ/ag+zFzbk6a39+VIgBrT9Ih9PB4l01T
	 Z5ICuh7OVa0MgOGizs1Gwa30N6kAgaUq0XYP6Gt5RiK2LxVjJ5W7ZnjtuqMIu7yN/PNyC
	 NzUGhgk1CkuJLFTOLk40w5JNJvhadZw70R5KVGdHd9AY80W5cD9CKO4wJjIMdr7gtxrDK
	 wQGwu6gUuhCpVm90mQJKJ+QFOMYE+rkfw0MrQp9JYYZSHrh3BZyvA0BrBDA6qESctkykG
	 Qf4h+pXKi5bUee4e6om9hvFgYbqx8MufJ4lXZ0gRlzRcadbcl+iqtLnG6f/SihIJi3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7qHoagp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446B2606A31D;
	Tue, 15 Dec 2026 18:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7qHoagp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9C01F00936;
	Tue, 15 Dec 2026 18:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358207;
	bh=l45++1VEm1p5RVsBdODD2IUVxyL7VJvBvYyheovUnGE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=C7qHoagpBfoTcKNPNLQVMDk9mmYyJWIVL22EbhZYzAqIPzguy7xrlJG/gyqRqSJTe
	 zgx2N8yOxYbA1NCVecMNJZ9ZyKgD4fNktjll0HbXVDg52s8gg3tdafD/lYl2diihAl
	 M7OJPUcFr4YYZGSFZLd5U16lA3XaIPu7mE6HHeyfxjE4SjV7X2js1vHqG/b0cjMBt8
	 djQamy7vt1gZ1ESF3v+1QDDZdGSJOUpI+bgREnY4Bq/N8k3kvHPYtJivxTUBkAxhPp
	 iQgtjH+cHzSW1WYlrp0TDuWOyIGnoKwBt525jfQeX8FH07pwvpDGgTJHAnkbzo/OpT
	 1gZYVyHzYaYug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B70392ED10;
	Tue, 15 Dec 2026 18:10:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] Bluetooth: hci_aml: initialize aml_dev_data earlier in
 probe
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179735820639.581697.6439617779488777938.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 18:10:06 +0000
References: <20261211152056.1711456-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261211152056.1711456-1-yuanfuxie@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: yang.li@amlogic.com, marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, ye.he@amlogic.com, stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Fri, 11 Dec 2026 23:20:54 +0800 you wrote:
> aml_serdev_probe() publishes the HCI device with hci_uart_register_device()
> before assigning amldev->aml_dev_data.  hci_uart_register_device() calls
> hci_register_dev(), which queues the power_on work before returning, so
> aml_setup() can run on the req_workqueue while the probe thread is still
> inside hci_uart_register_device() and aml_dev_data is still NULL.
> 
> aml_setup() reaches aml_download_firmware(), which dereferences
> amldev->aml_dev_data->iccm_offset with no NULL check once
> request_firmware() has succeeded and the firmware passes the minimum
> header size check (sizeof(struct aml_fw_len)), and crashes.  Trace
> from an unmodified v7.3 kernel with KASAN and lockdep, triggered by
> binding the driver to a stub serdev device:
> 
> [...]

Here is the summary with links:
  - Bluetooth: hci_aml: initialize aml_dev_data earlier in probe
    https://git.kernel.org/bluetooth/bluetooth-next/c/a2cb64077919

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


