Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835024;
	b=X2bOIiLKd8Ml8pwxHGxgQfH52bZnhIqfbkGNhT8FG9OWXqSxA9izT2wZOKivouOUmydn
	 hR/YhOcQK272EJn/uZRGsoxnAdvTJxiGEpLSZFQCjIXptFh1NfyNG4nN6nWTCye/KTzW8
	 YDnEBHDuNYOglUEJ7DuTdNiLhhB1v9e9EDsZrtgLY387dn7MQqpjULfWcWv/8uqf8fMMQ
	 9wVV2n8yWt15E8mbP6K2hqegf+FM/1PkMqJLcLQygfX73UDTtmEF3thSRtwWZ3jQ2WcD0
	 g0ztZWMZNYOw4EMJJU49h2T1J5AW5uracg82vmiss8rK4kvkokYVPdUFBZ1q5q+9gUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835024;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=73rOoTRYLXXXYd7Kxnu03ojdbRZRYIkwGsv4btWb0mU=;
	b=di4PH/IV5yhxKRnI9T+110sPe2lmsTO0vF0R8HGd48fWlZ7W9eaBeQAGXe5Bjmr3/VWs
	 iuKOt/39imJWNdwWModnjFqWsLuHVrBX6PXsBViAzs6j/x5ZtsVuqArOrq6lHHe1qnfBv
	 OFHwrYse78lRBW0qH5Y2dpPnCWZmo3IzFR0QHczmcy6Xc7me1F+juPbqSLLInw+uBE2rM
	 GHNSoF7yFQr3KayXGwvX+NtpFkSF+pHcSDrp5ULVyzLXVXJjfvfQ1/Uw+xLuWvt9+MR+e
	 wYqLZIBZhdX3EDuLamKGtyKMi85iIXpk7JGIDDUG+uPkpp5V5kXxdNHlOotkoh7ux7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT5MXZMk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B023606A33B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dT5MXZMk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCAE41F00A13;
	Wed,  9 Dec 2026 16:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835023;
	bh=73rOoTRYLXXXYd7Kxnu03ojdbRZRYIkwGsv4btWb0mU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dT5MXZMkwBWbY2T2GPaTJCLAHqFaX1DaTjJQaPwC/95yUzb0BMoBwSosXaxJpCIIa
	 RfPyXRjlTpasXTFdUzDIInmvchrld3cnKSR3wnAfDZQz/j+2e73XLOQ1y1kUYMGXuL
	 2CwnDnA5yQlrP0HD0KLPmpus5S0HiwqL+LXlYVUdzDxnbgJ8mcKqZ3qPhYB89nT4Cw
	 oNuSybEEfIKAEbjl75IpUZFSmN0g+5VdTM77lIVhSkhawDNZ611kdY1cgBMUAAwq//
	 QuwMeXU3EiR4LQnH5dcwf35CtTkXxhbP2SCuFDRteYKDAjoIx0GbnUq7UrcbJuNLyn
	 TdwJJ5IMebOGQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BCB3809A33;
	Wed,  9 Dec 2026 16:50:23 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v2] device: Don't rewrite unchanged cache on removal
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683502239.2493506.14871734018814354775.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:22 +0000
References: <20261205062926.65953-1-clinton.lee.taylor@gmail.com>
In-Reply-To: <20261205062926.65953-1-clinton.lee.taylor@gmail.com>
To: C.Lee Taylor <clintonlee.taylor@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, clinton.lee.taylor@gmail.com

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Sat,  5 Dec 2026 08:29:26 +0200 you wrote:
> When a temporary device is removed (remove_temporary_devices() once
> discovery has stopped), device_remove_stored() loads cache/<peer>,
> removes the ServiceRecords, Attributes and Endpoints groups and writes
> the file back with g_file_set_contents(), even when none of those groups
> existed. That is the normal case for a device that was only seen while
> discovering: its cache file holds just the cached name. Each write is a
> temporary file, fsync(), a rename and a directory fsync() on the main
> loop, once per expiring device.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v2] device: Don't rewrite unchanged cache on removal
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=ed06d3c33541

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


