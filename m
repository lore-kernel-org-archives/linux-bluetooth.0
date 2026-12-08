Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768413;
	b=4dUSX8Bd2W3DxJUefTTgsKAnIax0GJhZ8frvF28yN/R90KErRo+M9G0zQtvXTKonBzrX
	 ko0RjNGTwh+2sQ0IfNc05HXtsQuap/kPv0xiP/DUtniyROyahh8KaHH7ziUefc9Exh0aG
	 wQXDUJ8to7otms5p+SYcljnIQBxzNNMANc2dWVSksHKQNGPLnes0Z3P9oC13gP4PeDdPm
	 WBnADIcCBRHIKbjWjQwgTccu1AvSeS0aqlRIgevyGV4Chm4hptVpdBVeTPlgzSxYhi0Fc
	 3r1rMRM6mKhLstWaxHB5dhiRcrKCyg0Ke4x+XpeKAT1EckP6g363OwXiz8dp2w4+4QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768413;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Kq3oZH9DM1QpFYIxOR6GVXTyjGFQnsYZmMsJinXzBx8=;
	b=faIblN5EUiw0fh61T1Ib40Vrjuf3Y8/7B5BWsOZtgpO3EMZNRpjrShC5X1mYOmTyFLxd
	 eb+bT242Dl6yGynq6OMPetUFIachyoe8etbSwlppzL9Z6A4jr2YLJ2BFFcsYOks2tq4ar
	 riMUFY7uAGgPO47A3O4Sw8gAMZe2KYBKKYPi2cYm082ZI00ve0REMVKlGOxGWuyZ4MW6C
	 loAhP11ybRgzsQ5XGbTK2T+bBTA4/FfhlmWYZfso3T6vVEHT86rb2t+zxKdunXVYQLay/
	 IkONFGrXyXOCDhivJ8IzTrtN0oK25Rm2PBONnn9kfkBMBDH+vD0EHZRVpdwkvjkeBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYObgMgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D78606A685
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 22:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYObgMgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65C571F00936;
	Tue,  8 Dec 2026 22:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768413;
	bh=Kq3oZH9DM1QpFYIxOR6GVXTyjGFQnsYZmMsJinXzBx8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cYObgMgTQdFrSVPbSqXG7s59MufpmClHtXVGpU7emlRSaBb1tAzibb7kXXen37LqR
	 1Jsy56PF9VtjVfMWjlS7QawIX5jqWDpkGOlnALIHPW42qIwXvZqQpbELHNa4Dv1icr
	 Z/yqhAjxCIX7OXLJP64uEhw/URUGjXY3wl/U+7feBYXZa/5ev+WYE+zSciJap6t0ZH
	 olcUolQpfFxmz7RyZic9dAmfYcXDmoUWpFewqIVmUP1KFmJdBywTN0w5arB/j75LUk
	 RQeQJ73tqaYdvm+/qZQH9FHjWFqunJliAgLZTqaAEGAnoZuHoG3JiVtT5zJuzyu1XI
	 LgE9OomrglYHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B3F3808236;
	Tue,  8 Dec 2026 22:20:13 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2 1/3] device: Add btd_device_get_conn_params
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179676841189.1486307.2169892325890043742.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 22:20:11 +0000
References: <20261208160110.2561649-1-luiz.dentz@gmail.com>
In-Reply-To: <20261208160110.2561649-1-luiz.dentz@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  8 Dec 2026 11:01:08 -0500 you wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
> 
> Allow profiles to read the LE connection parameters tracked by the
> bearer and add a conn_params_changed profile callback so they can react
> to changes reported by MGMT_EV_CONN_SUBRATE.
> 
> Assisted-by: OpenCode:claude-opus-5.5
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2,1/3] device: Add btd_device_get_conn_params
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ede096782431
  - [BlueZ,v2,2/3] asha: Use btd_device_get_conn_params for connection interval
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=7eddaac985b3
  - [BlueZ,v2,3/3] unit: Remove test-asha-conn
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=4c7132870da3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


