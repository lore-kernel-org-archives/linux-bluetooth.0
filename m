Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325461;
	b=z4nh7g0qvJiaMBfx8nU60MfVbid/Cd+2tkZ1+D7WePeErNBF60AE/5cI6FuIfigFOcxX
	 AU8kApWd17ruc5vVixtyu4FmOnigoZM6EpkgFesBrsDs93QMmlfwr53KPrWJualjYBTJ7
	 bkWGpW9XEspuPMRnteFNEz97U5UhpKUYU7fEfnZysw7qWF3+fMzOMuhrvYJPorcnCRwZ6
	 74BJvukJ8hC5A8U094EEKjt6c8S0oGMW8vsDt4wSy9bEqxJpOh0pC2Gm895XPGebccQpE
	 fvfTfkfB47xRYSoq8izRjane8EmFgCCMkJnc1f3J0rcBjIaywI4T6LsoLswgToxjgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0wcbovyh+DvTjUpW+pC8xJJ8LOqLQeMj16viTgifkGM=;
	b=cAu/R9pWKkrsGETNQ6mWoJn6aeYTliYIwDoNwYNy/SSHYF0gstClcWlDOy7xoHoWVsyg
	 L8jF/LxrH20vBZy5plF4cPnaKcAXENqG0trYkqZdsVrjIWDY2IpE03zJNiAQ0RClCpIDj
	 pzTv24qPQdRM8SjCITjw1+sUYUX34XDHrJgTEdXoRIyAfUIoSCuFWdn4KK33wcL0NuF9+
	 ZqMi+hJnh4kjjCcliEY9BCm8uuqqXGD2AaFxBURWWU3cWU7DaYnTFKwL/XmOspYEsrDYj
	 XJmQWGsH/spimhfB/Ken5x7hGUdTFTwMKoFg0P9ONTiIGDA5BG7YVLuOs7ZsU4gYaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzU+G1Ai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F86606A333;
	Thu,  3 Dec 2026 19:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzU+G1Ai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5AD1F000CE;
	Thu,  3 Dec 2026 19:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325460;
	bh=0wcbovyh+DvTjUpW+pC8xJJ8LOqLQeMj16viTgifkGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OzU+G1AiZ7gps7T6eJhaoF8+/c16l3fp3zvNr5hUq3C513pD3WQy1f+EhwCMMQTCE
	 8SDuU9sE2WQSGvVIZ9HTu5g+2OuaZnWk8JMmvDOZNpoJppGKSl8/iZCxKlI1wokEsr
	 iqbh9TgxfqKfWWm+koshgEvmt6UcAYMOvW5FaCYLQqkXeKo99NjjuMxSQSp8KzgNOa
	 SjBhdmbqljH9jkt63oC0jbppNarHmc305xSjUbth/OjyaOWGqEX80k4usjA1r5prjD
	 Bv8elSGRrtPvZn5VNQp4W89wS+bFlc92PA2WRqZfgRFNZsUgeNq1dMYyPUs1R+SxVf
	 rnOAmfHGFUWZA==
From: Sasha Levin <sashal@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Pauli Virtanen <pav@iki.fi>,
	linux-bluetooth@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
Date: Thu,  3 Dec 2026 14:17:38 -0500
Message-ID: <20261203191738.638924-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZ+LeyRQSiVR4EbLvqtMbH6OMPp-ZCaMPY5w8ygWP0gFtg@mail.gmail.com>
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com> <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com> <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi> <CABBYNZ+LeyRQSiVR4EbLvqtMbH6OMPp-ZCaMPY5w8ygWP0gFtg@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 01:55:12PM -0500, Luiz Augusto von Dentz wrote:
>On Thu, Dec 3, 2026 at 1:52 PM Pauli Virtanen <pav@iki.fi> wrote:
>> There is LLVM build test (CheckKernelLLVM) with context analysis +
>> Werror enabled in the bluez CI.
>
>Is that using clang 23? Or do we need to update the container to use
>that version?

It needs clang 23. With an older clang CONFIG_WARN_CONTEXT_ANALYSIS
just gets turned off, so the test passes without checking anything.

--
Thanks,
Sasha
