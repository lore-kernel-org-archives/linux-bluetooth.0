Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358211;
	b=o5LzKzw2XeUmTHZ8OzTtGndkSch/pcjbDaBVHHd9hBvNg+SvBiKQ3RozSmskYn3ZKvDk
	 QdDrE8Hqay217Gzf9Q169wEtLaHTqoInbd9YNuFK9M0OWoJOQ/caLqt4Zwc+0YypoKHG8
	 EQR3id6B/CkJA2qu4U2+a3ujMsIoeQ12u2xUs5fd5ZryzFmN8W3OM9miDAnqw3FCjOgaH
	 0jSEkO3YnOxJfpVXsMSLRfMIXaKZcFR3e6bALHKnpwTL59OdsOiiYZMx+dyH2OdXO4UzX
	 VWylV5OBgV7QGi0xIMuphw3JIdD9WoCnwSrYZ3qgcXYc8CjwsM9sT+Evd57kQZmk3Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=J5nWtHwVzWyOcJ2pE8mWCJp62gqBuirtQRIrVPaYKuo=;
	b=ovr9pXE5sXERPRmuhtx5AH68lYCqxRus2SYgWTF+2RfGhwQHO/vJ9qPuY6h6MfZyC9fN
	 XC8qqx9eyjTVqEEQDBbQlnkg7kTjP6J7eMShWJiInTQaECBBVIP8dciyFZMOpiBR0K/RW
	 VpDySBY7BV+zp6TuyuQng+rqVmEPQXA6dsmHaYZQOnsBwDsP1mgayQZ0JX4ukOumqhbzo
	 6sj+eMcqmaRJgqqLLRkQZBO+xqYuecGGhxOA48kZDr5R1NV0AHYCYVk5ld8XGRN/MZ4vO
	 Xj5nfvcTePNQSfZLsqn9M85c6pztheyX/gBAOefmeG0M6xl+42WN5SSzNTKkGt+3H2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naGGTcTt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CD5606A31D;
	Tue, 15 Dec 2026 18:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naGGTcTt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C051F00936;
	Tue, 15 Dec 2026 18:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358210;
	bh=J5nWtHwVzWyOcJ2pE8mWCJp62gqBuirtQRIrVPaYKuo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=naGGTcTtw7YZMBD2ifBClX2yAEjflwvtciY7/S//Qink3bMsY7T//M7vAFUkMGMwL
	 rvgU81MFRfvR/BPn1UTjlyBveh96fVc5e7pzlDgJVUr2iYo8lH3XGAJMGkoGQxdhFu
	 Mmx9hIgk6rLN3+SvPHkdaYYxFgbG0Ewu0/gSJAu6+uOCLbugravsfNMVWwLWwW5GNw
	 wPaAfHiUz5VNLQNQJrXh7Wb+p3lnFAgclIG/2Y3b6p9bneduY4IToUGY0Z0By+Oqat
	 VAj+IWoVqHjjispXNvCuMq69Kh8e+eihnSr8oZIrtSKFNEK1LaEJ77verOBPmNKSaN
	 8AFGrH/Qa66gQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BA6392ED10;
	Tue, 15 Dec 2026 18:10:10 +0000 (UTC)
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
Subject: Re: [PATCH v3] Bluetooth: hci_qca: WCN3950: Drop baudrate change
 vendor
 event
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179735820939.581697.4753948642242027414.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 18:10:09 +0000
References: <20261215123444.2595003-1-mo@mowerk.net>
In-Reply-To: <20261215123444.2595003-1-mo@mowerk.net>
To: =?utf-8?b?VGltbyBLw7ZubmVja2UgPG1vQG1vd2Vyay5uZXQ+?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: brgl@kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com,
 lumag@kernel.org, shuai.zhang@oss.qualcomm.com, majidhhdri@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, bartosz.golaszewski@oss.qualcomm.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 15 Dec 2026 13:34:44 +0100 you wrote:
> The WCN3950 sends the vendor event for the baudrate change late, and it
> is taken as the answer to the last firmware segment:
> 
>   Bluetooth: hci0: QCA TLV response size mismatch
> 
> Drop it in qca_recv_event() and wait for it in qca_set_speed() on the
> WCN3950, as already done for WCN3990, WCN6750, WCN6855 and WCN7850.
> 
> [...]

Here is the summary with links:
  - [v3] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
    https://git.kernel.org/bluetooth/bluetooth-next/c/d01a7af308a4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


