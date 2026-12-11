Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007213;
	b=zxPW8VDQm6Z6ihEhwKifCLYifoluWKGX3hKBNbvUD5UOf65P0ZAI7GzNFwd7SLTOKXGM
	 4AAEDG8lPBgQ0R30nGkrNOPxXWwyEAVA4sG7TyomWX3mEGG2Eo1H65+DCFqGx7zbcCBLY
	 TVKPsJkAdA4abL5f8voq0bZEljGK0hjHd+HrACodLU0nNhBSCBihFVtzyPfH6SFR39Ziq
	 BhE0wlcvFFXOR3AvNryd2sPTaML2qlvLgxsVHf/ykBLzyLiqExLXrXm4quWqrQXd7Rg/R
	 nZIZ63z3iDNoNZ4d8WPg7w2xxe9kkqDpsY8m0aBHqqtQqykkJJ/ss9/eRzthi3mDDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=E/yptvdlE5wuB1VSIyaxuk/IxIQwG5rPQiJHMMTSjL0=;
	b=1bRVbL1jcX9DBAlVXOf5/X1cOOT04QinD40kaJ9Z0e5A09HMpSuv4UQAooFst51zm/Qe
	 R/cGWw0Uum7Ld0qRfFKip1w1bIvwJrYJnpY9mqdGzbpCJBlUNuDatroZK9GiQTSL6GC8o
	 fg1BADj37DMprJjOzeisR38/MMObqvO9GjTU0EIb6OtF9BbxfnWp0ED3IBhJUsLB+ks5Y
	 nGzBq3OODoXHR1UhQy1t/wtECNnhyCpqFMFSkIZTsP/G832TDmx8fvu7i2OR1ZHsN+OfE
	 ZY2VXQeLoY4yq2HUTydN0MJcijcIB7/ZSiKdw2iyoYCwyXdZxtPQ73mnnIzVK/z2eCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRhqYZqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBB6606A33C
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRhqYZqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1F11F01562;
	Fri, 11 Dec 2026 16:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007212;
	bh=E/yptvdlE5wuB1VSIyaxuk/IxIQwG5rPQiJHMMTSjL0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eRhqYZqTs/NhFLH0bO34gVKIFf0zGEBjXnhZMvABgyq2O69ArQw+XPmEYSrQa9Kgn
	 /rxDPF86AAD7hIgDeyTRQTgyKGdiHRa4xkScnaMCJ19LIOrAvgdFbxlo3WHUhg5b7I
	 gQ+LcjnufrX3Q9Aj4wKdwfVcGtPIpNin/32klZTrrC42c1wbQtSBytf949rikHVPYy
	 Jd+rQCqZlGvVtTutkTxVaEz9cpb+wX4IRJnTusbZhbdJ/xM8yIpmD3knLtP3amIAau
	 yQdvNRevUO7xhu8UvKVHNUb9tYaWBn1IrOMcOvI0qfXYGKCAieOxR5Qy7WWZNTU3v9
	 jhTEF2gUPLs4w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CBD391B055;
	Fri, 11 Dec 2026 16:40:12 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ RESEND] shared/ad: Return NULL instead of false in
 bt_ad_has_data
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179700721139.797133.7862294266658409270.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:40:11 +0000
References: <20261209024525.3378545-1-apusaka@google.com>
In-Reply-To: <20261209024525.3378545-1-apusaka@google.com>
To: Archie Pusaka <apusaka@google.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com, jyknight@google.com

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed,  9 Dec 2026 02:45:25 +0000 you wrote:
> From: James Y Knight <jyknight@google.com>
> 
> bt_ad_has_data() returns a pointer, but its NULL-ad check returns
> false. In C23, false is no longer a valid null pointer constant and
> cannot be implicitly converted to a pointer type, which breaks the
> build. Return NULL instead.
> 
> [...]

Here is the summary with links:
  - [BlueZ,RESEND] shared/ad: Return NULL instead of false in bt_ad_has_data
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=a4416271c7ec

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


