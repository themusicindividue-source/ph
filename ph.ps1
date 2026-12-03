Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Temporizador"
$form.Size = New-Object System.Drawing.Size(1200,800)
$form.StartPosition = "CenterScreen"

$button = New-Object System.Windows.Forms.Button
$button.Text = "Presioname"
$button.Location = New-Object System.Drawing.Point(130,100)
$button.Size = New-Object System.Drawing.Size(120,40)

$button.Add_Click({

    $script:window2 = New-Object System.Windows.Forms.Form
    $script:window2.Text = "Temporizador"
    $script:window2.Size = New-Object System.Drawing.Size(350,250)
    $script:window2.StartPosition = "CenterScreen"

    $script:restante = 60   # segundos

    # Etiqueta que muestra el tiempo (esto es lo que faltaba)
    $script:label = New-Object System.Windows.Forms.Label
    $script:label.Font = New-Object System.Drawing.Font("Segoe UI", 48, [System.Drawing.FontStyle]::Bold)
    $script:label.Dock = "Fill"
    $script:label.TextAlign = "MiddleCenter"
    $script:label.Text = [TimeSpan]::FromSeconds($script:restante).ToString("mm\:ss")
    $script:window2.Controls.Add($script:label)

    $script:timer = New-Object System.Windows.Forms.Timer
    $script:timer.Interval = 1000

    $script:timer.Add_Tick({
        $script:restante--
        $script:label.Text = [TimeSpan]::FromSeconds($script:restante).ToString("mm\:ss")

        if ($script:restante -le 0) {
            $script:timer.Stop()
            [System.Windows.Forms.MessageBox]::Show("¡Tiempo terminado!")
        }
    })

    # Detener el timer si cierran la ventana
    $script:window2.Add_FormClosing({
        $script:timer.Stop()
    })

    $script:timer.Start()
    [void]$script:window2.ShowDialog()
})

$form.Controls.Add($button)
[void]$form.ShowDialog()