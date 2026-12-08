Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716803;
	b=hOVquq0N6tQxWb/irGLBSh3L0g3dCLh5C5PHnVI2+3rF51/4hWPg8ulCqgPskHPdpmaq
	 cT1syKocOW0lG2rsF4OYd9X6E0xTHt1Xr6dqUi3mqZDZXaWP66kruQqlnbEnVKruJMtPh
	 fu15SCt98rz9gtMN2iBVJvk0HnCPdib54YmM0gZ6qBQs6w21+KT2knxHsGbjbykKkr5L/
	 Yq2w7etUpOJluLaI3I7Xrd5JJsyjkrb7vsG1PlT+PQ7K3DnGO230Zbq+UK6ViPmwl4kHM
	 Ef9jreHNQqctFZM7hMTX2buWniJ4eIubUPIaSXGuEWAawho9zN4eVX5sR7YZoyJQ7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716803;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mXanOJ4nHVb170tP1A6nyU1AGLZfbBvwcOKUREq/kk0=;
	b=Z/ZW1u63148cHJerlGipLDniNjsPjqQYBbU2iEmc4oJs5NSa6HKrxwSg0OxxNUAoq9zE
	 s4D1gPqkPKYEsHM5iOnvb3uErPP380vYQw8+x6KobRLid9BWpaVZ6xLiTOWLKDReSl+OO
	 ePh+erQ09ANYe5gmxruAIIyKvnIyNeNTcZsFsotf65osdMGjpAU22YYomZcZwQHeqmmaI
	 13PiDoiTUekLPnX2DVOLJh1Gc2B0J30FciP4ixe1zPb4o/uNbQBh+RDD25Xxhk0Zl+pjP
	 +U4sNXYMAwmghMuLAF2K1oeOlIFkk2yw6nstRFIoRb0qL3+ZpXVx6EBQAgGzZmLgfIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elLg5RtX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F8D606A31D;
	Tue,  8 Dec 2026 08:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elLg5RtX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354591F0092B;
	Tue,  8 Dec 2026 07:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716802;
	bh=mXanOJ4nHVb170tP1A6nyU1AGLZfbBvwcOKUREq/kk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=elLg5RtXTKYP1hSjQaiJLMcME686xEzeIAsH60oopPQQpSyWBa1YMlYVq17ZuawaZ
	 RNvIg58DQg8PldvLsj4YkqG0Un+OH+1taAlqJSQICTwNsJmIEeZLt7AOA8qAjO8yEp
	 FlK77ytCyNYn9ybyHtjliOD//ABIrbD8HVqzC47KxSQ4nq9tMeCS1Ghhr+AYuaH3If
	 NnWjLp7yeKsT9GqblLg5T8uiPt2dSo2V+5qUncAZC1wQawOvnfvbHpmuTZqZs+FCeN
	 eTlx42ccYBODVSY8KXNokpYDlVaS3ksu2cIKpJSU95eOOM5Ng8bv9HpG0amXL6A4MQ
	 0RkgN8Ach3d+Q==
Date: Tue, 8 Dec 2026 07:59:55 +0000
From: Lee Jones <lee@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
Message-ID: <20261208075955.GG12361@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
 <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
 <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>

On Mon, 07 Dec 2026, Luiz Augusto von Dentz wrote:

> Hi Lee,
> 
> On Mon, Dec 7, 2026 at 3:24 PM Luiz Augusto von Dentz
> <luiz.dentz@gmail.com> wrote:
> >
> > Hi Lee.
> >
> > On Mon, Dec 7, 2026 at 10:49 AM Lee Jones <lee@kernel.org> wrote:
> > >
> > > These issues were reported by Sashiko.
> > >
> > > This series addresses ten critical and high issues across Bluetooth
> > > 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> > > driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> > > reference and device teardown serialisation, Intel PCIe ring index and
> > > NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> > > lookup safety, and Qualcomm memdump work cancellation.
> > >
> > > Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> > > Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> > > Cc: Alexander Aring <alex.aring@gmail.com>
> > > Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> > > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > > Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> > > Cc: Chris Lu <chris.lu@mediatek.com>
> > > Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> > > Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> > > Cc: Ho-Jeong An <tedd.an@intel.com>
> > > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > > Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> > > Cc: Kiran K <kiran.k@intel.com>
> > > Cc: linux-arm-kernel@lists.infradead.org
> > > Cc: linux-arm-msm@vger.kernel.org
> > > Cc: linux-bluetooth@vger.kernel.org
> > > Cc: linux-mediatek@lists.infradead.org
> > > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > > Cc: Marcel Holtmann <marcel@holtmann.org>
> > > Cc: Matthias Brugger <matthias.bgg@gmail.com>
> > > Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> > > Cc: Sean Wang <sean.wang@mediatek.com>
> > > Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
> > >
> > > Lee Jones (10):
> > >   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
> > >   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
> > >   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
> > >   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
> > >   Bluetooth: 6lowpan: Unlink devices without allocation in
> > >     disconnect_devices()
> > >   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
> > >   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
> > >   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
> > >   Bluetooth: hci_bcm: Avoid dereferencing freed device in
> > >     bcm_device_exists()
> > >   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
> > >
> > >  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
> > >  drivers/bluetooth/btmtkuart.c    |   3 +-
> > >  drivers/bluetooth/hci_bcm.c      |  22 +++--
> > >  drivers/bluetooth/hci_qca.c      |   2 +
> > >  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
> > >  5 files changed, 120 insertions(+), 86 deletions(-)
> > >
> > > --
> > > 2.56.1.915.g69d5ec7298-goog
> >
> > Sashiko flagged 2 problem with this set:
> 
> https://sashiko.dev/#/patchset/20261207154915.2417-1-lee%40kernel.org

Thanks for the heads-up.  I'll look into those very soon and get v2 out.

-- 
Lee Jones
